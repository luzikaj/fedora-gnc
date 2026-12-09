# Login screen

A fresh install of the kit (the ISO, or `fedora-setup.sh` on a machine
without a login screen) logs in through **greetd** with the **Noctalia** login screen (niri preselected), which falls
back to the kit's text login when it can't start (a VM without 3D).

A machine that already had a login screen keeps it: on **Ultramarine** or
Fedora KDE that's **SDDM** (the KDE screen), on Fedora Workstation **GDM**.
The kit only sets right-handed Dvorak there. To switch, use `gnc-login`:

```
gnc-login             # which login screen is in use
gnc-login greetd      # the kit's: the Noctalia screen (text login as the fallback)
gnc-login text        # the kit's text login only
gnc-login back        # back to the one you had (SDDM, Plasma Login, GDM, …)
```

Run it as yourself (it asks for sudo). The change shows from the **next boot**;
switching straight away would end your session. Nothing is uninstalled, so
`gnc-login back` always works; the one you had is remembered in
`/etc/onehand/previous-login`.

Your choice is kept in `/etc/onehand/login-choice`. A system upgrade (such as
Ultramarine 44 → 45) may switch to its own login screen, SDDM or the newer
**Plasma Login** (the KDE one with a clock, a round avatar and Uśpij /
Uruchom ponownie / Wyłącz). If yours was the kit's, the next `gnc-update`
switches back; from the next boot you see the Noctalia screen again.

## If the new login screen doesn't come up

Black screen or a blinking cursor after the reboot:

1. **Ctrl + Alt + F3**, log in with your user name and password.
2. `gnc-login back`, then `sudo reboot`.

The Noctalia screen writes why it fell back to the text login to
`/var/log/noctalia-greeter/gnc-greeter.log`. To keep the text login for good:
`gnc-login text` (or `sudo touch /etc/onehand/text-login`).

A machine with the GNOME work session (`gnc-work-session`) keeps **GDM**:
`gnc-update` records `gdm` as the choice there and never switches it.

## Two screens

The Noctalia login screen shows on every screen but takes the keyboard on
one only, not always the one in front of you. `gnc-update` pins it to the
main screen (ASUS; the `ONEHAND_MAIN_MONITOR` setting, as for gnc-monitors)
when two screens are connected; by hand, inside niri:

```
gnc-login screen        # only on the main screen, from the next login screen
gnc-login screen all    # on every screen again
```

It's the `[output] name` line in `/var/lib/noctalia-greeter/greeter.toml`.

## Keyboard

The text login uses the console's keyboard layout, the Noctalia screen and
SDDM their own; all should be right-handed Dvorak. If one isn't:
`gnc-keyboard-check --fix` (see [keyboard.md](keyboard.md)).

## Boot screen

While the computer starts and shuts down it shows the kit's **boot screen**:
the logo and name on dark blue, with Fedora's spinner below (and the disk
password box in the middle, if you encrypt the disk). It's a Plymouth theme,
`/usr/share/plymouth/themes/onehand`.

```
gnc-bootscreen            # which one is in use + a check of what it needs
gnc-bootscreen onehand    # the kit's
gnc-bootscreen fedora     # Fedora's (the computer maker's logo + spinner)
```

No boot screen? `gnc-bootscreen` checks each thing it needs and names the
first missing one: Plymouth installed, the theme's files, `rhgb` on the kernel
line (without it Linux shows boot messages instead of the picture), and the
theme inside this kernel's boot image. `gnc-bootscreen onehand` fixes all of
them (it adds `rhgb quiet` with grubby when missing); reboot after it.

Switching rebuilds the boot image (about a minute) and shows from the next
boot; kit updates keep your choice. It appears only with `rhgb quiet` on the
kernel line (Fedora's default). The picture is made from the kit's wordmark by
`node tools/branding-bootscreen.js`.
