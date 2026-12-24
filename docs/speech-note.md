# Speech Note: reading aloud (and backup dictation)

> **Dictation is now Voxtype** ([dictation.md](dictation.md)): Mod + c and
> Mod + i use it when it's installed. Speech Note reads the clipboard aloud
> (Mod + a / x), and dictates only on a machine without Voxtype.

Speech Note (from Flathub) turns speech into text and text into speech,
**offline**, on your own computer. In One-Handed Fedora Remix it types dictated text
straight into whichever window has focus: an editor, the browser, a chat or
the terminal.

## Keys

| Mod + | Action | Keycap |
|---|---|---|
| `c` | **start dictating** into the focused window | [L] |
| `i` | **stop dictating** (the text is typed in) | [B] |
| `a` | **read the clipboard aloud** | [F] |
| `x` | **stop reading** / cancel | [C] |

To read something aloud: select it, copy it (tap Right Ctrl, then `c`), then
press Mod + `a`.

With the listening mode set to **One sentence**, dictation stops by itself
after a pause, so Mod + `i` is rarely needed.

## First time

1. Open **Speech Note** from the launcher (Mod + `'`), or use the Welcome
   window's "Dictation" step.
2. In its languages and models settings, choose **Polish** and download a
   **speech-to-text** model (Whisper works well) and a **text-to-speech** voice.
3. Set the listening mode to **One sentence**.

Models are downloaded once and kept on disk; nothing is sent to the internet
while you dictate.

## How it works

- Speech Note waits in the tray from login, so a dictation starts instantly.
- Its window floats and **never takes the focus**: the text goes into the
  window you were in.
- It types through **ydotoold**, a small system service that provides a
  virtual keyboard (`onehand-ydotoold.service`). keyd leaves that virtual
  keyboard alone, so dictated Polish letters come through unchanged.

## If it doesn't type

- `systemctl status onehand-ydotoold`: the virtual keyboard should be running.
- Check that a model is downloaded and Polish is selected in Speech Note.
- The shortcuts run `gnc-speech <action>` (which starts Speech Note in the
  tray first if it isn't running); try `gnc-speech start-listening-active-window`
  in a terminal to see any error message.
- Mod + c opens Speech Note's window instead of dictating: it wasn't running.
  Close the window (it stays in the tray) and press Mod + c again; the kit
  turns on "Use system tray" so closing the window no longer quits it.
- "Action invocation is not enabled in settings": Speech Note → Settings →
  Accessibility → tick **Allow external applications to invoke actions**
  (the kit's setup and `gnc-update` turn it on; this is for a machine that
  hasn't had them since Speech Note arrived).

## Changing the keys

They're in `~/.config/niri/config.kdl`, in the section marked
"voice: Speech Note". Other available actions include `start-listening`
(text goes into Speech Note's own window) and `start-listening-clipboard`
(text goes to the clipboard).
