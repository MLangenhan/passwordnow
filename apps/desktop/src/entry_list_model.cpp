// SPDX-License-Identifier: AGPL-3.0-or-later

#include "entry_list_model.hpp"

#include <cstddef>

namespace pwn {

EntryListModel::EntryListModel(QObject* parent)
    : QAbstractListModel(parent),
      entries_{
          {QStringLiteral("GitHub"), QStringLiteral("alex@beispiel.de"),
           QStringLiteral("github.com"), true},
          {QStringLiteral("Uni-Portal"), QStringLiteral("alex.muster"),
           QStringLiteral("login.uni-musterstadt.de"), true},
          {QStringLiteral("Online-Banking"), QStringLiteral("4711 0815"),
           QStringLiteral("banking.bank-beispiel.de"), true},
          {QStringLiteral("Studierendenportal Universität Musterstadt – Prüfungsverwaltung"),
           QStringLiteral("alexander.mustermann-beispielname@studierende.uni-musterstadt.de"),
           QStringLiteral("pruefungen.uni-musterstadt.de"), false},
          {QStringLiteral("Spotify"), QStringLiteral("alex@beispiel.de"),
           QStringLiteral("accounts.spotify.com"), false},
          {QStringLiteral("Steam"), QStringLiteral("alex_spielt"),
           QStringLiteral("store.steampowered.com"), false},
          {QStringLiteral("Mail"), QStringLiteral("alex@beispiel.de"),
           QStringLiteral("mail.beispiel.de"), true},
          {QStringLiteral("Cloud-Speicher"), QStringLiteral("alex"),
           QStringLiteral("cloud.beispiel.de"), false},
      } {}

int EntryListModel::rowCount(const QModelIndex& parent) const {
    // In a list only the invisible root has children. Asking for the children of a
    // real row must return 0, or views would try to draw a tree.
    if (parent.isValid()) {
        return 0;
    }
    return static_cast<int>(entries_.size());
}

QVariant EntryListModel::data(const QModelIndex& index, int role) const {
    if (!checkIndex(index, CheckIndexOption::IndexIsValid | CheckIndexOption::ParentIsInvalid)) {
        return {};
    }

    const Entry& entry = entries_[static_cast<std::size_t>(index.row())];
    switch (role) {
        case Qt::DisplayRole:
        case TitleRole:
            return entry.title;
        case UsernameRole:
            return entry.username;
        case UrlRole:
            return entry.url;
        case FavoriteRole:
            return entry.favorite;
        default:
            return {};
    }
}

QHash<int, QByteArray> EntryListModel::roleNames() const {
    return {
        {TitleRole, "title"},
        {UsernameRole, "username"},
        {UrlRole, "url"},
        {FavoriteRole, "favorite"},
    };
}

}  // namespace pwn