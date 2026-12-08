# Video Editing Starter Kit

A small, brand-free setup for editing videos with Claude Code. Point Claude Code at this kit and it does the setup for you. Then you attach your footage and say "edit this video."

## Easy install (let Claude do it)

1. Install **Claude Code** (the desktop app is easiest) and sign in with a paid Claude plan.
2. In Claude, open **Settings → Connectors** and connect your video editor (for example **Tella**) and, if you want music, **Epidemic Sound**.
3. Start a new Claude Code chat and paste this:

   > Set up the Video Editing Starter Kit from https://github.com/gustavolugo-MST/Video-Editing-Starter-Kit. Put it in a folder named "Video Editing" inside my Documents folder, install everything it needs, and walk me through the rest.

4. Claude creates the folder, downloads the kit, installs the tools, installs the motion-graphics skills, runs a practice video to make sure everything works, and then interviews you to fill in your brand guide. It will ask your permission before installing anything, and your computer may ask for your password once.
5. When Claude says the HyperFrames skills are installed, **restart Claude Code** so they load.

That's it. From now on:

1. Open Claude Code and attach your **Video Editing** folder.
2. Attach your raw footage.
3. Say: **"edit this video."**

The full step-by-step guide for after install is in `Video-Editing-Starter-Kit-Guide.pdf` (in this folder).

## What you need (and what it costs)

- A paid **Claude** plan that includes Claude Code.
- A screen recorder and online video editor, such as **Tella**. It isn't required, but the kit's clean-up steps (removing filler words and silences, auto-zooms, captions) are written for Tella, which is what the author uses to record parts of the video. If you edit somewhere else, export the video and Claude can still add music, intro/outro graphics, and finished exports with the scripts in this kit. Check that your plan includes exports and the Claude connector.
- An **Epidemic Sound** account (optional: music and sound effects).
- A Mac, or a Windows PC with [WSL](https://learn.microsoft.com/windows/wsl/install) (Windows Subsystem for Linux). Claude installs the two tools the kit needs: **ffmpeg** (assembles and processes the video) and **node** (runs the motion graphics). Everything else in this kit is free.
- Strongly recommended: a clip-on or wireless microphone (see Recording setup).
- Optional: a three-point lighting setup.

Plans and prices change, so check each site before you sign up.

**On Windows?** Install WSL first, then open Claude Code from inside it so the scripts can run. One script, `hdr2sdr.swift` (iPhone HDR to SDR), only works on a Mac.

## Your "Video Editing" folder

Create (or have Claude create) one folder named **Video Editing** inside **Documents**, and put this kit inside it. The kit already contains everything else, so you don't need to make any other folders:

- `raw-footage/`: your original clips.
- `projects/`: one folder per video. Each has its own `exports/` folder where the finished files go.
- `styles/`: your saved edit styles.
- `scripts/`: the FFmpeg helpers.
- `graphics/`: the intro/outro templates.
- `.claude/skills/`: the skills Claude uses, including `video-editing`.
- `BRAND.md`: your brand guide.

Before editing a video, always attach this folder in Claude Code. It's where Claude finds your skills, brand guide, scripts, and saved styles, and where it saves your finished videos.

The skill is called **video editing** (`.claude/skills/video-editing/SKILL.md`). Start a chat with `/video-editing` or just say "edit this video."

## Recording setup

**Video**
- DSLR option: 24mm lens at f/3.2, 4K, 30 fps.
- Or an iPhone: Settings → Camera → Record Video → 4K at 30 fps.
- Keep 30 fps everywhere. The scripts export at 30 fps, so mixing frame rates causes stutter.

**Audio**
- Good audio matters more than video. Viewers forgive a soft picture, not bad sound.
- The author uses the DJI Mic 3 2-person compact wireless microphone system. Clip the mic to your shirt, close to your mouth.
- Do a quick test clip and listen with headphones before the real take.
- **No mic?** In a quiet room you can get by with your phone's mic: record close to the phone and test first. On an iPhone you can also switch on spatial audio recording, or use an adapter to plug a mic receiver straight into the phone.

**Lighting (optional)**
- Three-point light setup:
  - **Key light**: your main light, in front of you at about 45° to one side, slightly above eye level.
  - **Fill light**: softer, on the opposite side, to lighten the shadows.
  - **Back light**: behind you, aimed at your head and shoulders, to separate you from the background.
- Set all three lights to 4000K (a neutral white), and set the camera's white balance to 4000K too. Matching them keeps skin tone natural and consistent from clip to clip.

**Framing and delivery**
- Put the lens at eye level and look at the lens, not the screen.
- Leave one second of silence before you start and after you finish. It makes cuts clean.
- Pause for a beat after a mistake and say the line again. Filler and silence are easy to cut in your editor.
- For Reels, keep your face and text in the middle of the frame (the top and bottom are covered by the app).

## Music rules

- Epidemic Sound tracks are licensed for your own channels. For YouTube, add your channel to the whitelist in your Epidemic account, or you may get Content ID claims.
- Instagram and TikTok have their own music rules. Music you add in the editor is covered by Epidemic. Don't mix in trending sounds from other apps unless you post it inside that app.
- Keep music quiet under your voice (the scripts do this for you).

## Privacy before you post

Blur anything that identifies a person or place unless you have permission: house numbers, street signs, license plates, documents, and other people's faces (especially kids). Also blur account IDs, IP addresses, and other identifiable account information that shows on screen. Ask Claude to blur them; it uses `scripts/blur.py`. Blurring only affects what's visible in the picture, so check that nothing identifying is said out loud either.

## Save your edits as skills (important)

Your markdown (`.md`) files are the most important part of working with Claude.

- When you like a version of your video, tell Claude: "create a skill / style .md file for this edit in my video editing style and add it." It saves the settings (captions, music level, graphics, pacing) in the `styles/` folder so you don't have to explain them again.
- For each new video, open a **new chat** and point Claude to the skills or style files you want. Claude reads only those instead of a long chat history, which cuts token usage.

## Use

Tell Claude: "edit this video." It follows the workflow in the `video-editing` skill: clean up in your editor, export, add music and an intro/outro, and deliver a finished file in `projects/<date>-<name>/exports/`.

Graphics are plain templates (dark background, indigo accent) until your brand guide is filled in. Ask Claude to change colors, fonts, or layout in `graphics/`.

## Back up your footage

Raw 4K footage is big (roughly 400 MB or more per minute). `raw-footage/` is the working copy Claude reads. Keep a second copy of the originals on an external drive or cloud storage, and delete from the phone or camera only after you've checked the backup. If your computer is running low on space, move old raw clips to the external drive and keep only the current video's footage in the folder.

**Finished videos** live in `projects/<date>-<name>/exports/` on your computer. They are not uploaded to GitHub (the `.gitignore` skips `projects/` and `raw-footage/` because the files are too big). To back up or share finished videos, copy the `exports/` folder to Google Drive, iCloud, Dropbox, or an external drive.
