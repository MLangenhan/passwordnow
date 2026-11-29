# PasswordNow – Design

This document is the reference for the desktop app's look and behaviour.
The interactive mockups live on the design canvas
(<https://claude.ai/artifact/2zRZFJgtgr5hQW54CpYKqH>, artboards "1b" and
"Unterseite · …"). Exported screenshots go in [`screens/`](screens/).

---

## 1. Principles

1. **A tool, not an exhibition.** Usability wins every trade-off.
2. **Most visits are short.** People open the app when autofill didn't work.
   Every password is at most **one click** away; so are Settings and Lock.
3. **No boxes.** Structure comes from spacing, type size and hairlines, not
   from cards and frames. Exceptions: the dock tab ("Lasche") and the
   split-flap tiles of the generator.
4. **Calm by default, alive where something happens.** Motion only appears
   where the user acts (copy, generate, lock) or where data really changes
   (one-time codes, security score).

### Security rules for the UI

1. Passwords are masked by default; revealing is a deliberate action.
2. Copying works without ever showing the password.
3. Locking removes all content immediately. No blurred previews.
4. Critical actions (link device, delete account) get their own, unmistakable
   confirmation.
5. Domains are always clearly visible (phishing).
6. User text is plain text only: `Text.PlainText`, never rich text or HTML.
7. Everything is usable with the keyboard.

---

## 2. Colours

| Token | Hex | Use |
|---|---|---|
| `background` | `#0E0F0C` | Window background |
| `backgroundText` | `#171914` | Giant background typography (lock-screen clock) |
| `surface` | `#151712` | Selected list row, split-flap tiles |
| `dock` | `#171914` | Dock tab fill |
| `hairline` | `#1C1F18` | Row separators |
| `border` | `#2A2E25` | Inactive outlines, empty bars, dock outline |
| `borderStrong` | `#3A3F33` | Outline buttons, input underline |
| `textPrimary` | `#EDEFE6` | Titles, primary text |
| `textData` | `#D6DACD` | Data: passwords, codes, generated values |
| `textSecondary` | `#B4BAAB` | Secondary actions, inactive navigation |
| `textMuted` | `#8E9486` | Labels, meta information, hints |
| `accent` | `#C6F432` | Lime accent (see rules below) |
| `accentHover` | `#DDFF6E` | Accent on hover, links on hover |
| `onAccent` | `#0E0F0C` | Text and icons on accent fills |
| `caution` | `#F2C94C` | Security score 60–79 |
| `warning` | `#FF8A5B` | Leaks, unsaved changes, code about to expire |
| `warningText` | `#FFB08A` | Warning text on dark background |

**Accent rules**

- **Filled accent** only for **the one main action** of a view
  ("+ Neu" on Start, "Speichern" in the editor, "Kopieren" in the generator,
  "Ja, im Tresor speichern" when changing a password) and for the active dock
  item.
- **Accent as a detail** (icons, dots, underlines, rings, bars) may appear
  more often.
- **Pure white** (`textPrimary`) belongs to titles. Data uses `textData`.

**Security score colours**: ≥ 80 `accent` ("Gut."), 60–79 `caution`
("Geht so."), < 60 `warning` ("Handlungsbedarf."). Applies everywhere the
score appears, including the small indicator in the header.

---

## 3. Typography

Typefaces (SIL Open Font License, bundled with the app):

- **Geist** for the whole UI
- **Geist Mono** for passwords, codes, keyboard shortcuts and anything that is
  typed character by character

| Role | Size | Weight | Notes |
|---|---|---|---|
| Security score | 112 px | Light (300) | letter-spacing −0.06em |
| Lock-screen clock | 360 px | Light | `backgroundText` colour |
| Generator value | 32 px (24 px for > 24 chars) | Mono Regular | on split-flap tiles |
| Entry detail title | 30 px | SemiBold | |
| Page title | 24 px | SemiBold | letter-spacing −0.02em |
| Search input | 21 px | Medium | |
| Wordmark | 16 px | Bold | "PasswordNow" + accent "_" |
| List title | 15 px | Medium | elide right |
| Body | 14 px | Regular | |
| Secondary | 13 px | Regular / Medium | |
| Meta | 12 px | Regular | |
| Section label | 11–12 px | Medium | UPPERCASE, letter-spacing 0.1em, `textMuted` |

Long titles are elided with "…" (`Text.ElideRight`); e-mail addresses may use
`Text.ElideMiddle` so the domain stays visible.

---

## 4. Layout (1280 × 800 reference)

| Measure | Value |
|---|---|
| Page side margin | 56 px |
| Header | top 32 px, height 44 px |
| Content area | from y = 104 px to 96 px above the bottom |
| Column gap | 64–80 px |
| List row height | 52–56 px |
| One-time code row | 46 px |
| Minimum click target | 40 × 40 px (44 preferred) |

**Header** (all pages): wordmark left; right: security indicator (20 bars +
score), sync status, search (magnifier, expands), **+ Neu**.

**Bottom zone** (all pages):

- **Dock tab ("Lasche")** in the centre, growing out of the window edge.
  Shape (576 × 64 px): sides rise at 45°, very rounded top corners, concave
  fillets into the bottom edge.
  SVG path: `M0 64 L4 64 Q24 64 38.1 49.9 L64 24 Q88 0 122 0 L454 0 Q488 0 512 24 L537.9 49.9 Q552 64 572 64 L576 64 Z`
- Dock items: Start, Alle Einträge, Favoriten, Generator, Sicherheit | divider |
  Einstellungen, Sperren. The active item is an accent pill with its label;
  the others are icons with tooltips.
- **Bottom left**: two-line status (page specific, e.g. clipboard countdown).
- **Bottom right**: two keyboard shortcuts relevant to the page.

---

## 5. Components

| Component | Behaviour |
|---|---|
| **Copy button** | Copy icon in accent. After copying it becomes a ring with the remaining seconds that empties smoothly (30 s). Only one countdown at a time (the clipboard holds one item). |
| **Username** | Clicking the username copies it; the line shows "Benutzername kopiert · 30 s" in accent. |
| **URL on hover** | Hovering an entry title slides in its domain next to it. |
| **Filter / tab** | Text with a 2 px accent underline when active. |
| **Pill** | Rounded outline. Accent outline + white text = active, grey = excluded. |
| **Toggle** | 38 × 22 px track; accent when on. |
| **Security bars** | 20 bars of rising height; filled count = score / 5; colour from the score rules. |
| **Split-flap** | Each generated character sits on its own tile with a centre seam. |
| **Outline button** | `borderStrong` outline, `textPrimary` text. |

---

## 6. Motion

Easing for everything unless noted: `cubic-bezier(0.2, 0.7, 0.2, 1)`.

1. **Main pages (dock):** the new page slides in from the side where it sits in
   the dock; the old page slides out the other way. About 260 ms.
2. **Tabs and filters inside a page:** no sliding, only a quick cross-fade
   (about 140 ms). Sliding is reserved for main pages.
3. **Manual lock:** the app shrinks in a circle into the lock button (460 ms).
   **Automatic lock:** immediate, no animation.
4. **Start:** staggered fade-in; every element has started after 40 ms, each
   fades in over 200 ms.
5. **Generator "Neu würfeln":** split-flap, every tile flips through random
   characters of the same kind and settles left to right (about 1 s).
6. **Security page:** bars grow one after another and the score counts up
   (under 1 s).
7. **Countdown rings** empty continuously (1 s linear steps); one-time code
   rings turn `warning` in the last 5 seconds.
8. **"Reduce motion"** in the operating system turns all animations off.

---

## 7. Pages

### Start
Two columns: **Zuletzt benutzt** (left, 8 rows: title + username, copy icon) and
**Generator** + **Einmalcodes** (right, several codes at once with rings).
Devices are only shown in the header when more than one is linked.

### Alle Einträge
Filters (Alle · Logins · Notizen · Karten · Identitäten · WLAN, cross-fade),
sort, list on the left (400 px), details of the selected entry on the right:
username, masked password with reveal, one-time code with ring, website, note,
"Erstellt · Geändert".

### Eintrag bearbeiten
Underlined inputs. The generator unfolds at the password field. Options on the
right: favourite, "Auch auf Subdomains ausfüllen" (off by default), vault, note.
Bottom left: "Ungespeicherte Änderungen" in `warning`.

### Generator
Tabs Zeichen · Passphrase · PIN. Large split-flap value, strength in bits and an
estimated cracking time. Options per mode. Bottom left: legend for pills
(accent outline = used, grey = excluded). Section **"Kopiert, aber nicht
gespeichert"**: only passwords that were copied but never saved in an entry;
hidden when empty, deleted after 7 days.

### Sicherheit
Large score with bars, categories **Geleakt · Schwach · Doppelt**, affected
entries with "Passwort ändern", explanation of the k-anonymity leak check.

### Passwort ändern
Warning that the change only takes effect once it is made on the website too.
Three steps: copy new password · open `https://<stored domain>/.well-known/change-password`
· confirm. The old password stays active in the entry until confirmed.

### Einstellungen
Sections on the left; rows with toggles, selects and outline buttons on the
right.

### Sperrbildschirm
Giant clock in the background, wordmark, "Tresor gesperrt", master password
field (underline), "Entsperren", Windows Hello. Empty submit shakes the field.
