// SPDX-License-Identifier: AGPL-3.0-or-later

#include "pwn/secret_buffer.hpp"

#include <gtest/gtest.h>

#include <algorithm>
#include <array>
#include <cstdint>
#include <sstream>
#include <type_traits>
#include <utility>

namespace {

    using pwn::SecretBuffer;

    // Checked at compile time: the build fails if someone makes the class copyable.
    static_assert(!std::is_copy_constructible_v<SecretBuffer>);
    static_assert(!std::is_copy_assignable_v<SecretBuffer>);
    static_assert(std::is_nothrow_move_constructible_v<SecretBuffer>);
    static_assert(std::is_nothrow_move_assignable_v<SecretBuffer>);

    bool is_all_zero(std::span<const std::uint8_t> bytes) {
        return std::ranges::all_of(bytes, [](std::uint8_t b) { return b == 0; });
    }

    TEST(SecretBuffer, TakeFromCopiesAndWipesSource) {
        std::array<std::uint8_t, 7> source{ 'h', 'u', 'n', 't', 'e', 'r', '2' };
        const std::array<std::uint8_t, 7> expected = source;

        const SecretBuffer secret = SecretBuffer::take_from(source);

        EXPECT_TRUE(std::ranges::equal(secret.expose_secret(), expected));
        EXPECT_TRUE(is_all_zero(source));
    }

    TEST(SecretBuffer, PrintingDoesNotRevealContents) {
        std::array<std::uint8_t, 7> source{ 'h', 'u', 'n', 't', 'e', 'r', '2' };
        const SecretBuffer secret = SecretBuffer::take_from(source);

        std::ostringstream printed;
        printed << secret;

        EXPECT_EQ(printed.str().find("hunter2"), std::string::npos);
        EXPECT_EQ(printed.str(), "SecretBuffer([REDACTED; 7 bytes])");
    }

    TEST(SecretBuffer, ZeroedHasRequestedSizeAndOnlyZeros) {
        const SecretBuffer secret = SecretBuffer::zeroed(32);

        EXPECT_EQ(secret.size(), 32u);
        EXPECT_TRUE(is_all_zero(secret.expose_secret()));
    }

    TEST(SecretBuffer, CanBeWrittenThroughExposeSecretMut) {
        SecretBuffer secret = SecretBuffer::zeroed(3);
        const std::array<std::uint8_t, 3> values{ 1, 2, 3 };

        std::ranges::copy(values, secret.expose_secret_mut().begin());

        EXPECT_TRUE(std::ranges::equal(secret.expose_secret(), values));
    }

    TEST(SecretBuffer, MoveConstructionTransfersOwnership) {
        SecretBuffer original = SecretBuffer::zeroed(16);

        const SecretBuffer moved = std::move(original);

        EXPECT_EQ(moved.size(), 16u);
        // The moved-from object must be empty, not "half valid".
        EXPECT_TRUE(original.empty());                  // NOLINT(bugprone-use-after-move)
        EXPECT_TRUE(original.expose_secret().empty());  // NOLINT(bugprone-use-after-move)
    }

    TEST(SecretBuffer, MoveAssignmentTransfersOwnership) {
        SecretBuffer target = SecretBuffer::zeroed(4);
        SecretBuffer source = SecretBuffer::zeroed(8);

        target = std::move(source);

        EXPECT_EQ(target.size(), 8u);
        EXPECT_TRUE(source.empty());  // NOLINT(bugprone-use-after-move)
    }

}  // namespace