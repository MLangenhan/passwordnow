// SPDX-License-Identifier: AGPL-3.0-or-later

#include "pwn/secret_buffer.hpp"

#include <algorithm>
#include <ostream>
#include <utility>

#include "pwn/secure_memory.hpp"

namespace pwn {

    SecretBuffer::SecretBuffer(std::size_t size)
        : data_(std::make_unique<std::uint8_t[]>(size)), size_(size) {
    }

    SecretBuffer SecretBuffer::zeroed(std::size_t size) {
        return SecretBuffer(size);
    }

    SecretBuffer SecretBuffer::take_from(std::span<std::uint8_t> source) {
        SecretBuffer secret(source.size());
        std::ranges::copy(source, secret.expose_secret_mut().begin());
        secure_zero(source);
        return secret;
    }

    SecretBuffer::~SecretBuffer() {
        wipe();
    }

    SecretBuffer::SecretBuffer(SecretBuffer&& other) noexcept
        : data_(std::move(other.data_)), size_(std::exchange(other.size_, 0)) {
    }

    SecretBuffer& SecretBuffer::operator=(SecretBuffer&& other) noexcept {
        if (this != &other) {
            wipe();
            data_ = std::move(other.data_);
            size_ = std::exchange(other.size_, 0);
        }
        return *this;
    }

    std::span<const std::uint8_t> SecretBuffer::expose_secret() const noexcept {
        return { data_.get(), size_ };
    }

    std::span<std::uint8_t> SecretBuffer::expose_secret_mut() noexcept {
        return { data_.get(), size_ };
    }

    std::size_t SecretBuffer::size() const noexcept {
        return size_;
    }

    bool SecretBuffer::empty() const noexcept {
        return size_ == 0;
    }

    void SecretBuffer::wipe() noexcept {
        secure_zero(expose_secret_mut());
    }

    std::ostream& operator<<(std::ostream& out, const SecretBuffer& secret) {
        return out << "SecretBuffer([REDACTED; " << secret.size() << " bytes])";
    }

}  // namespace pwn