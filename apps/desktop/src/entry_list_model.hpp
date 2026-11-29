// SPDX-License-Identifier: AGPL-3.0-or-later

/**
 * @file
 * @brief List model of vault entries for the QML user interface.
 */

#pragma once

#include <QAbstractListModel>
#include <QByteArray>
#include <QHash>
#include <QString>
#include <QVariant>
#include <QtQml/qqmlregistration.h>

#include <vector>

namespace pwn {

    /**
     * @brief Provides vault entries (title, username, website) to QML lists.
     *
     * Passwords are deliberately not part of this model: a list never needs them.
     * They are fetched one at a time, only when the user copies or reveals one.
     *
     * For now the model holds sample data. Later the entries come from the Rust core.
     */
    class EntryListModel : public QAbstractListModel {
        Q_OBJECT
            QML_ELEMENT

    public:
        /** @brief The data each entry offers, available in QML under the names from roleNames(). */
        enum Role {
            TitleRole = Qt::UserRole + 1,
            UsernameRole,
            UrlRole,
            FavoriteRole,
        };

        /**
         * @brief Creates the model and fills it with sample entries.
         *
         * @param parent Qt parent object that owns this model, if any.
         */
        explicit EntryListModel(QObject* parent = nullptr);

        /**
         * @brief Returns the number of entries.
         *
         * @param parent Must be invalid: a list has no nested rows.
         * @return The number of entries, or 0 for a valid parent.
         */
        [[nodiscard]] int rowCount(const QModelIndex& parent = QModelIndex()) const override;

        /**
         * @brief Returns one value of one entry.
         *
         * @param index Which entry (row).
         * @param role Which value of the entry, e.g. TitleRole.
         * @return The value, or an empty QVariant for an invalid index or unknown role.
         */
        [[nodiscard]] QVariant data(const QModelIndex& index, int role = Qt::DisplayRole) const override;

        /**
         * @brief Maps each role to the name QML uses for it.
         *
         * @return For example TitleRole → "title", so a delegate can use `title`.
         */
        [[nodiscard]] QHash<int, QByteArray> roleNames() const override;

    private:
        struct Entry {
            QString title;
            QString username;
            QString url;
            bool favorite = false;
        };

        std::vector<Entry> entries_;
    };

}  // namespace pwn