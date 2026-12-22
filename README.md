# The House of the Dead 4 VR, modded by RionRage (v1.0)

**Looking for *The House of the Dead 4 Special VR*?** It is a separate app:
[read about it](special/README.md) or
[download it](https://github.com/RionRage/HOTD4-VR-RionRage/releases/tag/special-v1.0).

A modded build of the native Meta Quest / Steam Frame port of Sega's
*The House of the Dead 4* (Lindbergh arcade, 2005), from
[lindbergh-recomp-ports](https://github.com/lialan/lindbergh-recomp-ports).

**Made for the Steam Frame, where it plays at its best. It also runs great on
the Meta Quest 3.**

**This is a standalone VR app (an APK) that runs on the headset itself.** No PC
is needed to play.

**Known issue:** the reflective metal floor in stage 1 looks wrong and can
flicker. If the frame rate drops, pick a lower resolution in the mod menu.

**The game itself is not included.** The APK holds the port: the game's code
recompiled to run natively on the headset, plus the VR host. You need your own
copy of the arcade game.

## What this mod changes

- **Stereo 3D that works for this game:** the 3D world has its own depth and
  eye separation, and the 2D (HUD, menus, route selection, movies) sits on a
  flat screen in front of you without flicker or z-fighting.
- **Mod menu** (left controller's menu button), new items:
  - *3D thumbstick controls* (off by default): when on, the left stick
    changes depth and the right stick changes eye separation.
  - *UI distance*: Close (default), Far, Farther.
  - *Shootable area box*: a wire frame showing where you can shoot.
    Point outside it and pull the trigger to reload.
  - *Shot flashes*: the red/blue flashes where shots land, hidden by default.
  - *Texture filtering*: anisotropic Off / 2x / 4x / 8x (default) / 16x.
  - *Resolution*: a new "Headset's own" choice renders at the headset's native
    size.
- **Reloads you can feel:** the gun flashes hot orange, with two hard rumbles
  like a clip going in. The game's floating reload arms and gun are gone.
- **Two guns:** player 1 is the left hand and player 2 is the right.
- **Automatic reload** when the gun is empty, and holding the trigger keeps
  firing after a reload.
- **Shake the gun** to get zombies off you when you're grabbed.
- **No distracting post effects** (glare, blur, full-screen fades) in normal
  play. They stay on when you're hit or grabbed, and in cutscenes.
- Fixes: a crash when a stage ends and the next one loads (tested through
  the stage 1 boss into stage 2), a crash on the first shot, cutscenes going
  black between camera cuts, and a black intro movie at boot.

## Install on Steam Frame

Install the APK with FramePort, and put the game files in the
`HouseOfTheDead4` folder as described in step 2 below.

## Install on Meta Quest 3

1. Turn on developer mode on the headset. Install the APK with
   [SideQuest](https://sidequestvr.com) or:

   ```
   adb install -r HouseOfTheDead4VR-RionRage-v1.0-quest.apk
   ```

2. Copy your game's `elf`, `fs` and `drv` folders to the headset's shared
   storage, into a folder named `HouseOfTheDead4`. The executable must end up
   at `/sdcard/HouseOfTheDead4/elf/hod4M.elf`:

   ```
   adb push elf fs drv /sdcard/HouseOfTheDead4/
   ```

   The port runs only one version of the game: `hod4M.elf` with SHA-256
   `72fdd45830acd9317ec1e4f97de35a270c94746068fdaf827381c91bb47aa296`.
   Some dumps contain this file under the name `hod4Ms_HD.elf`. If yours
   does, copy it over `elf/hod4M.elf`.

3. Start *The House of the Dead 4 VR* from *Unknown Sources*. The first time,
   allow it access to all files, then start it again. Or grant access from a
   computer:

   ```
   adb shell appops set --uid org.lindbergh.hotd4.vr MANAGE_EXTERNAL_STORAGE allow
   ```

If the game is missing or is a different version, the app closes and explains
why in `Android/data/org.lindbergh.hotd4.vr/files/HOW-TO-ADD-THE-GAME.txt`.

## Controls

The trigger fires. Grip reloads, or point off the screen and pull the trigger.
A thumbstick click is Start, and coins are automatic. The left menu button
opens the settings.

## Source

`source-patches/` holds this mod's changes as two patches:

- `lindbergh-recomp-ports.patch` applies on top of lindbergh-recomp-ports at
  commit `de69b41f15bc0a3a3481029cea8f6b92da87664a`.
- `lindberghrecomp-runtime.patch` applies to its `lindberghrecomp` submodule
  at commit `d287a3c796dddf6cc4058f0994c66189afa25157`.

Build it as described in the upstream README. On Windows,
`source-patches/build-win.ps1` builds it. Edit the paths at its top to
match your setup.

For your own headsets you can build one APK with your game inside. It unpacks
on the first start, so there's nothing to copy:

```
.\build-win.ps1 hotd4 -WithGame <your HOTD4 folder>
```

That APK contains the game's files. Keep it to yourself; don't share it.

## Credits

- Port and runtime: [lialan/lindbergh-recomp-ports](https://github.com/lialan/lindbergh-recomp-ports),
  built on [sp00nznet](https://github.com/sp00nznet)'s
  [lindberghrecomp](https://github.com/sp00nznet/lindberghrecomp) and
  [pcrecomp](https://github.com/sp00nznet/pcrecomp). MIT License.
- VR mod: RionRage.

*The House of the Dead* is a trademark of SEGA. This project is not affiliated
with or endorsed by SEGA.
