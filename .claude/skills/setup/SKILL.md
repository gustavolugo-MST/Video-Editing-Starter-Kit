---
name: setup
description: One-time setup of the Video Editing Starter Kit. Use when the user asks to set up or install the kit, or when `.setup-complete` is missing from the Video Editing folder.
---

# Setup

Do these in order. Tell the user what you are about to install before running anything, and let them approve each install. Do not skip the practice run.

1. **Find the folder.** The kit should live in a folder named `Video Editing` inside the user's Documents folder. If you were pointed at the GitHub repo and it is not there yet, create `Documents/Video Editing` and clone `https://github.com/gustavolugo-MST/Video-Editing-Starter-Kit` into it (`git clone`; if git is missing, download the repo zip instead). Do not nest a second `Video-Editing-Starter-Kit` folder inside it: the kit's files go directly in `Video Editing`. If a folder with that name already has other files, ask before touching it.
2. **Detect the platform** (`uname -s`). macOS: use Homebrew. Windows: the kit runs inside WSL (Ubuntu); if the user is on plain Windows without WSL, tell them to install WSL (https://learn.microsoft.com/windows/wsl/install) and reopen the folder from there, then stop.
3. **Run `scripts/check-setup.sh`.** Install whatever it reports MISSING, with the user's approval:
   - macOS: if `brew` is missing, tell the user to install Homebrew from https://brew.sh (it needs their password), then `brew install ffmpeg node`.
   - WSL/Linux: `sudo apt update && sudo apt install -y ffmpeg`, and Node.js 18 or newer (use nvm or the NodeSource instructions at https://nodejs.org if apt's version is older).
   Run `scripts/check-setup.sh` again until it prints "All required tools found." `swiftc` is optional (Mac only, for iPhone HDR clips).
4. **Install the HyperFrames skills:** run `npx hyperframes skills update` in this folder. Tell the user to restart Claude Code afterwards so they load.
5. **Connectors.** Check whether the user's video editor (e.g. Tella) and Epidemic Sound tools are available. If not, tell the user to connect them in Settings → Connectors. They are not required to finish setup.
6. **Practice run:** `scripts/try-sample.sh`. It builds a fake clip and runs it through the pipeline. Confirm `projects/sample/test-final.mp4` exists, then offer to delete `projects/sample/`.
7. **Brand guide:** if `BRAND.md` says "NOT FILLED IN YET", interview the user with its questions one at a time, fill it in, and change the status line to "Filled in". The user can instead paste a brand guide from Claude Design.
8. **Finish:** create an empty file named `.setup-complete` in the folder, then tell the user the three steps for every video: attach the Video Editing folder, attach the raw footage, say "edit this video". Mention the PDF guide `Video-Editing-Starter-Kit-Guide.pdf`.

If any step fails, stop, show the user the error in plain words, and say what is blocked. Never create `.setup-complete` unless steps 3 and 6 succeeded.
