# Passwords: KeePassXC

KeePassXC keeps your passwords in one encrypted file (a `.kdbx` database),
offline, protected by one master password. **Mod + F7** opens it from anywhere,
or brings it to the front when it's already open.

## First time

1. **Mod + F7** → **Create new database** → a name → a strong master password
   (the only one you have to remember) → save the file, e.g. in
   `~/Documents/Passwords.kdbx`.
2. Keep a copy of that file somewhere safe (a USB stick, cloud storage): it's
   encrypted, and without it the passwords are gone.

## Every day

| Keys (in KeePassXC) | What |
|---|---|
| **Mod + F7** | open KeePassXC / bring it to the front |
| type a few letters, or **F3** | search (Esc clears it) |
| ↑ / ↓ | pick an entry |
| **Ctrl + c** | copy the password (cleared from the clipboard after 10 s) |
| **Ctrl + b** | copy the user name |
| **Ctrl + Shift + u** | open the entry's web address |
| **Enter** | edit the entry |
| **Ctrl + n** | new entry |
| **Ctrl + l** | lock the database (the master password unlocks it) |

Right Ctrl and Right Shift are sticky in the kit: **Right Ctrl, c** copies the
password one key at a time. Then paste with **Right Ctrl, v** in the login
form.

Auto-Type (KeePassXC typing the login for you) doesn't work under Wayland,
which niri uses: copy and paste instead, or add the **KeePassXC-Browser**
extension to your browser, which fills in logins (KeePassXC → Settings →
Browser Integration → tick your browser).

Source: [KeePassXC keyboard shortcuts](https://git.hackliberty.org/Git-Mirrors/keepassxc/src/branch/fix/snap-build/docs/topics/KeyboardShortcuts.adoc).
