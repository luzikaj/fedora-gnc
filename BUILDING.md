# Building One-Handed Fedora Remix

How to turn this repository into a bootable installer ISO, test it and install
it, plus how to update machines that are already set up. Every step here has
been done end to end; the timings are from a real build in a VM. (Easiest of
all: let GitHub build it, see [Build it on GitHub](#build-it-on-github-no-vm).)

| You want to… | Go to |
|---|---|
| make a new installer ISO without a VM (GitHub builds it) | [Build it on GitHub](#build-it-on-github-no-vm) |
| make a new installer ISO on your own machine / VM | [1–5](#1-prepare-a-build-machine) |
| test the ISO in a VM | [6](#6-test-it-in-a-vm) |
| install on a PC or laptop | [7](#7-install-on-real-hardware) |
| update a machine that's already set up | [8](#8-update-machines-that-are-already-set-up) |
| set up an existing Fedora/Ultramarine without reinstalling | [9](#9-set-up-an-existing-machine-without-the-iso) |
| fix a failed build | [Troubleshooting](#troubleshooting) |

---

## How the build works

```
fedora-setup.sh (package lists)  ─┐
files/ (configs, scripts)          ├─► build-spin.sh ─► kickstart ─► livemedia-creator ─► ISO
niri-spin-base.ks, branding.ks   ─┘                     (≈450 lines)   (Fedora's installer,
                                                                        run on this machine)
```

- `build-spin.sh` reads the package lists from `fedora-setup.sh` and the files
  from `files/`, and writes one kickstart (`build/onehand-spin.ks`).
- **livemedia-creator** (Fedora's own tool for live images) runs Fedora's
  installer to install that system into a disk image, then compresses it into a
  live ISO.
- Your configs and big files (the JetBrains Toolbox) are copied into the image
  straight from the build folder; they're never written into the kickstart.

**The ISO's Fedora release is the build machine's release.** Build on Fedora 45
to get One-Handed Fedora Remix 45. Building another release from the same machine isn't
supported by Fedora's tools.

---

## Build it on GitHub (no VM)

The private repository **luzikaj/onehand-iso** builds the ISO with GitHub
Actions from this kit, so steps 1–5 below aren't needed. It's separate and
private on purpose: this kit is public, but the ISO contains software that
isn't ours to share, so it must never be public.

**Build:** on GitHub open luzikaj/onehand-iso → Actions → **build-iso** → *Run
workflow* (pick the kit branch and Fedora release if you need to), or

```
gh workflow run build-iso -R luzikaj/onehand-iso
```

It also runs by itself every Monday, but only if the kit changed since the
last ISO. A build takes about 1–1½ hours; follow it with
`gh run watch -R luzikaj/onehand-iso`.

**Download** (GitHub CLI signed in once with `gh auth login`):

```
tools/download-iso.sh              # newest ISO: downloaded, joined, checked, in out/iso-…/
tools/download-iso.sh iso-TAG      # a specific one (gh release list -R luzikaj/onehand-iso)
```

On Windows, in PowerShell (GitHub CLI: `winget install --id GitHub.cli`, then
`gh auth login`; the script also works copied on its own, e.g. to Downloads):

```
.\tools\download-iso.ps1             # newest ISO, joined and checked, in out\iso-…\
.\tools\download-iso.ps1 iso-TAG     # a specific one
```

If Windows won't run scripts: `powershell -ExecutionPolicy Bypass -File .\tools\download-iso.ps1`.
Then write it with Rufus in **DD mode** (or Fedora Media Writer).

GitHub takes files up to 2 GB, so the release holds the ISO in parts plus
`SHA256SUMS`; the script joins and checks them. Then go on with
[6](#6-test-it-in-a-vm) or [7](#7-install-on-real-hardware). The newest three
ISOs are kept.

How it works: the workflow runs `tools/ci-build-iso.sh` in a privileged
`fedora:<release>` container on an Ubuntu runner (livemedia-creator needs root
and loop devices). That runs `build-spin.sh` as an ordinary user, exactly as
in a VM. The container has SELinux off, so `build-spin.sh` labels the whole
image itself in a last `%post` step, and `ci-build-iso.sh` refuses an ISO
without labels (it would boot but refuse every login). A failed run keeps the
installer logs for 7 days as its `build-logs` artifact.

## 1. Prepare a build machine

A Fedora installation of the release you want to build: a real machine or a
VM. Building in a VM keeps your own system untouched, and that's how it's been
done so far.

| | Minimum | Recommended |
|---|---|---|
| OS | Fedora (the release to build) | a fresh Fedora VM, fully updated |
| CPUs | 2 | 4+ (compression is CPU-bound) |
| RAM | 4 GB | **8 GB** (4 GB works but swaps and is much slower) |
| Free disk | 30 GB | 40 GB+ (VM disk of 90 GB has been comfortable) |
| Network | needed | wired or fast Wi-Fi: ≈ 3–4 GB of packages are downloaded |
| 3D graphics | not needed for building | |

On Windows, close other VMs first: a VM on Windows' hypervisor fails to start
when memory runs out (`WHvSetupPartition failed: ERROR_NO_SYSTEM_RESOURCES`).

Bring the system up to date before building:

```
sudo dnf upgrade --refresh -y && sudo reboot
```

## 2. Get the repository

```
git clone git@github.com:YOUR-NAME/one-handed-fedora-remix.git
cd one-handed-fedora-remix
```

(Or unpack `onehanded-remix-repo.tar.gz`.) A folder path **without spaces** is best.
If it has spaces, the build automatically works in `~/onehand-spin-build`
instead.

Note the commit you build from, so you can find it again later:

```
git log -1 --oneline
```

## 3. Decide what goes in (optional)

Everything is read from the repository; change it there before building.

| To change | Edit |
|---|---|
| apps, repositories, Flatpaks, removed packages | the lists at the top of `fedora-setup.sh` |
| configs (keys, niri, editors, terminal …) | the files in `files/` |
| language, time zone, live-image size | `niri-spin-base.ks` |
| name in the system, installer, boot menu | `PRODUCT="…" ./build-spin.sh` (default `One-Handed Fedora Remix`) |
| ISO file name / disc label | `NAME=… ./build-spin.sh` (default `OneHanded-Fedora-Remix`, no spaces) |
| free-space limit | `MIN_FREE_GB=… ./build-spin.sh` (default 28) |

Commit changes before building, so the ISO matches a commit.

## 4. Check everything first (a few minutes)

```
./build-spin.sh --generate-only
```

This builds nothing big, but checks everything the long build depends on.
The first run takes ≈ 10–15 minutes and later runs are faster.

1. Installs the build tools (lorax, livemedia-creator, pykickstart), the first
   time only.
2. Sets up every third-party repository and checks it has packages for this
   Fedora release.
3. Downloads the latest k9s, lfk, Fresh and JetBrains Toolbox, and checks their checksums.
4. Writes the kickstart and validates it.
5. Checks every package **exists**.
6. Checks all packages **install together** (dnf's dependency solver, nothing
   installed).

It ends with:

```
==> The package set resolves cleanly
==> Kickstart ready: …/build/onehand-spin.ks
```

If it stops, the message says what's wrong: see
[Troubleshooting](#troubleshooting). Fix it before starting the long build.

## 5. Build the ISO (≈ 1–1½ hours)

```
./build-spin.sh
```

It repeats the checks, cleans up leftovers from earlier builds, checks free
space, sets SELinux to permissive for the build (it's restored afterwards,
even on failure), and runs livemedia-creator. Leave the terminal alone: long
stretches print nothing.

What you'll see, with times from a 4-CPU / 4 GB VM:

| Stage | Last lines on screen | Took |
|---|---|---|
| installer starts | `anaconda 45.x for One-Handed Fedora Remix 45 started` | 1 min |
| packages download and install | progress lines, then `Konfigurowanie zainstalowanego systemu` / `Configuring installed system` | ≈ 35 min |
| boot image | `Tworzenie initramfs` / `Creating initramfs` | ≈ 3 min |
| your setup steps | (configs, Toolbox, keyboard check, branding) | 1 min |
| image installed | `Disk Image install successful` | |
| **compression** | `Creating a squashfs only runtime` (silent, CPU at 100 %) | **≈ 30 min** |
| live boot image | `Rebuilding initrds` | ≈ 5 min |
| done | `Done: …/out/OneHanded-Fedora-Remix-45-<date>-<time>.iso` | |

The ISO ends up in **`out/`** (about 3.4 GB). To see whether a quiet stage is
still working: `top` (look for `mksquashfs` or `dnf`), or
`sudo du -sh /var/tmp/lmc-work-*` twice a minute apart.

Then:

```
cd out
sha256sum OneHanded-Fedora-Remix-45-*.iso > OneHanded-Fedora-Remix-45.sha256    # note the checksum
git tag iso-45-$(date +%Y%m%d) && git push --tags       # mark the commit it came from
```

## 6. Test it in a VM

### Test it in virt-manager (recommended on Linux)

On a One-Handed Fedora Remix (or any Fedora) machine, virt-manager gives the test VM real
3D graphics, so niri and Ghostty work exactly as on hardware:

```
virt-install --name remix-test --memory 6144 --vcpus 4 --disk size=40 \
  --cdrom out/OneHanded-Fedora-Remix-45-*.iso --osinfo fedora-unknown --boot uefi \
  --video model.type=virtio,model.acceleration.accel3d=yes \
  --graphics spice,listen=none,gl.enable=yes
```

Or in virt-manager: new VM from the ISO, "Customize configuration before
install", then Firmware **UEFI**, Video **Virtio + 3D acceleration**, Display
Spice **Listen: None + OpenGL**. Details: [docs/virtualization.md](docs/virtualization.md).
Remove the test VM afterwards with `virsh undefine remix-test --nvram --remove-all-storage`.

### Test it in VMware Workstation (on Windows)

1. **Get the ISO checked:** `tools\download-iso.ps1` downloads, joins and
   checks a GitHub-built one. An ISO copied from elsewhere: compare
   `Get-FileHash .\OneHanded-Fedora-Remix-45-*.iso -Algorithm SHA256` with
   its `SHA256SUMS` (a cut-short copy has happened before).
2. **Create a VM:** Create a New Virtual Machine → Typical → "I will install
   the operating system later" → Linux, **Fedora 64-bit** → 60 GB disk.
3. **Before the first start**, VM → Settings:
   - **Memory** 4–8 GB, **Processors** 2–4;
   - **CD/DVD**: "Use ISO image file" → the ISO, "Connect at power on";
   - **Display**: tick **Accelerate 3D graphics**, **Graphics memory** 1–2 GB.
     niri needs it: without it the screen stays black after
     `Calling import-environment without a list…`;
   - **Options → Advanced → Firmware type: UEFI**.

   3D greyed out? Update the Windows GPU driver; or, with the VM off and
   VMware closed, add `mks.enable3d = "TRUE"` to the VM's `.vmx` file.
4. **Boot.** The live session logs into niri and the **Welcome** window opens:
   - `h` / `t` or the arrows move, Enter chooses, Esc goes back.
   - Choose **Install One-Handed Fedora Remix on this computer**.
5. If **Ghostty doesn't start** (weak virtual GPU), Mod + Enter opens **foot**
   instead. Still a black screen with 3D on: Ctrl + Alt + F3, log in as
   `liveuser`, `journalctl --user -b | grep -iE "niri|error" | tail -30`.

## 7. Install on real hardware

1. **Write the ISO to a USB stick** (8 GB+; it will be erased):
   - **Windows:** Rufus. Pick the stick and the ISO, click START, and when asked,
     choose **DD image mode**. Afterwards Windows shows a "RAW" partition and
     offers to format it: **cancel**.
   - **Linux:** Fedora Media Writer, or
     `sudo dd if=OneHanded-Fedora-Remix-45-….iso of=/dev/sdX bs=4M status=progress oflag=sync`
     (sdX = the stick; check with `lsblk`).
2. **Boot from the stick:** boot menu key at power-on (often F8, F11 or F12).
   Secure Boot can stay on.
3. **Try first if you like:** the live session changes nothing on the disk.
4. **Install** from the Welcome window, or the launcher (Mod + ') → *Install
   One-Handed Fedora Remix*. In the installer:
   - keep the keyboard as it is (right-handed Dvorak)
   - "use the whole disk" **erases** it; choose custom partitioning to keep data
   - create your user with **administrator** ticked
   - passwords and disk passphrase: **plain characters only**, no ą ę ś, because
     the login screen and the disk-unlock prompt have no Polish letters
5. **Restart** and remove the stick. Log in on the text screen; niri starts.
6. **The Welcome checklist** opens at each login until you choose *All done*:
   - Wi-Fi
   - Flathub apps
   - the Polish dictation model
   - screens
   - the keyboard check
   - updates

## 8. Update machines that are already set up

No reinstall needed. First see whether it's needed:

```
gnc-version          # installed kit version, and what's new since
```

It prints the installed version (commit date + hash, e.g. `2026.11.24+719d097`)
and checks for a newer kit, in your clone of the repo (`git fetch`) or on
GitHub through `gh` if you're logged in. Once a day after login a notification
also says when a newer kit exists. `gnc-version --check` exits 0 (up to
date), 10 (newer kit) or 2 (can't tell), for scripts.

The short way: **`gnc-update`** does all of it. It pulls your clone (or clones
the kit to `~/git/fedora-gnc` the first time), runs `update/update.sh`, then
updates the whole system (`sudo dnf upgrade --refresh`, `flatpak update`), and
says at the end whether to reboot. Run it as yourself; it asks for sudo.

```
gnc-update            # the kit, then the system
gnc-update kit        # only the kit
gnc-update system     # only dnf + Flatpaks
gnc-update --check    # only look: newer kit? how many updates?
```

By hand instead, from the repository, on the machine to update:

```
git pull
update/update.sh --dry-run    # what it would do
update/update.sh
```

(`update/update.sh` builds the update package from the clone and runs it; the
package on its own works too: `tar xzf onehand-update-*.tar.gz` and
`onehand-update/update.sh`.) It shows "old -> new" version at the start and
records the new one in `/etc/onehand/version`, with the clone's path, so the
next `gnc-version` knows where to look.

Then log out and in. Replaced files are kept as `.bak.<date>`, and a niri
config that doesn't validate is rolled back. It also renames the system to
"One-Handed Fedora Remix" (step 8 of the script). On Ultramarine, see
`update/README.txt` for how to undo that if you prefer the Ultramarine name.

## 9. Set up an existing machine without the ISO

On a running Fedora or Ultramarine (any desktop), as your normal user:

```
./fedora-setup.sh --dry-run
./fedora-setup.sh
```

This installs the same apps and configs on top of what's there. An existing
login screen (GDM, SDDM) is kept: choose **niri** there.

---

## Troubleshooting

| Symptom | Cause and fix |
|---|---|
| `--generate-only` hangs at **"Checking kickstart file"** | Something large was written into the kickstart. Big files belong in `$WORK/bigfiles` (see `make_payload` in `build-spin.sh`); the kickstart should be ≈ 450 lines. |
| **"The packages don't install together"** | dnf's explanation is printed above it. Typically a package needs something another one excludes; adjust the lists in `fedora-setup.sh` or `niri-spin-base.ks`. |
| **"No Fedora NN repository at …"** | A COPR or vendor repo isn't built for that release yet. Wait, drop the package, or build on the release before. |
| **"These packages aren't available for Fedora NN"** | A package was renamed or dropped in that release; fix the list in `fedora-setup.sh`. |
| **"The installer stopped"** | The error lines from all installer logs are printed above it. Full logs: `build/installer-logs/` and `build/livemedia-creator.log`. |
| **"Only N GB free"** | Delete old `out/` folders, or enlarge the VM disk (`MIN_FREE_GB` lowers the limit at your own risk). |
| `anaconda … pre-release` in the log | Older kits; the build now passes `--isfinal`. |
| `Calling import-environment without a list…` on the VM screen | Harmless warning. If the screen stays black, the VM has no 3D graphics: VMware → Settings → Display → Accelerate 3D graphics (see step 6). |
| Installer says **"root Wayland socket not found"** | It was started with `sudo`. Start it as the desktop user: `liveinst` (the Welcome window does this). |
| **Ghostty doesn't start** | No GPU (VMs). Mod + Enter falls back to foot. |
| **Typed text comes out with stray capitals** | A sticky Shift tap was still active; it's forgotten after 1 s. Wait a moment, or press Backspace and retype. |
| **ISO doesn't boot / hash differs** | The copy was incomplete. Copy again, compare `sha256sum` / `Get-FileHash`, write with DD mode. |
| **Keyboard is QWERTY** on the console or login screen | `gnc-keyboard-check --fix` |

---

## Release checklist

1. [ ] Changes committed, `CHANGELOG.md` updated.
2. [ ] `./build-spin.sh --generate-only` ends with "resolves cleanly".
3. [ ] `./build-spin.sh` ends with `Done: …iso`.
4. [ ] Checksum noted; tag pushed (`iso-<release>-<date>`).
5. [ ] Live session boots, Welcome window opens, the installer starts.
6. [ ] Installed system: login, niri, Welcome checklist, `gnc-keyboard-check` all ✓.
7. [ ] Set-up machines updated with `tools/make-update-package.sh`.
