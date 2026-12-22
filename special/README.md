# The House of the Dead 4 Special VR, modded by RionRage (v1.0)

A modded build of the native Meta Quest / Steam Frame port of Sega's
*The House of the Dead 4 Special* (Lindbergh arcade, 2006), from
[lindbergh-recomp-ports](https://github.com/lialan/lindbergh-recomp-ports).

**This is a standalone VR app (an APK) that runs on the headset itself.** No PC
is needed to play. It is a separate app from *The House of the Dead 4 VR*, and
the two can be installed side by side.

**The game itself is not included.** The APK holds the port: the game's code
recompiled to run natively on the headset, plus the VR host. You need your own
copy of the arcade game.

**Tested on:** the Steam Frame. This build has not been tested on a Quest 3.

## What this mod changes

- **HUD and shooting screen in the middle of your view.** It used to sit too
  high.
- **SHAKE!!** When a zombie grabs you, the word flashes in front of you. Shake
  the gun to break free.
- **Reloads you can feel:** the gun flashes hot orange, with two hard rumbles
  like a clip going in. The game's floating reload arms and gun are gone.
- **Two guns:** player 1 is the left hand and player 2 is the right.
- **Automatic reload** when the gun is empty.
- **Mod menu** (left controller's menu button), new items:
  - *Resolution*: a new "Headset's own" choice renders at the headset's native
    size. It is heavy; pick a lower one if the frame rate drops.
  - *Shot flashes*: the red/blue flashes where shots land, hidden by default.
  - *Texture filtering*, *UI distance* and *3D thumbstick controls*.

## Install on Steam Frame

Install the APK with FramePort, and put the game files in the
`HouseOfTheDead4Special` folder as described in step 2 below.

## Install on Meta Quest 3

1. Turn on developer mode on the headset. Install the APK with
   [SideQuest](https://sidequestvr.com) or:

   ```
   adb install -r HouseOfTheDead4SpecialVR-RionRage-v1.0-quest.apk
   ```

   If you have the original port's version installed, uninstall it first: it is
   signed with a different key, so this one can't update it.

2. Copy your game's `elf` and `fs` folders to the headset's shared storage,
   into a folder named `HouseOfTheDead4Special`. The executable must end up at
   `/sdcard/HouseOfTheDead4Special/elf/hod4M.elf`:

   ```
   adb push elf fs /sdcard/HouseOfTheDead4Special/
   ```

   The port runs only one version of the game: `hod4M.elf` with SHA-256
   `b84c70d9940d5f5fa7d287fd8c6b050444fdcbc2fd742d3afc74a1099bbec5fe`.

3. Start *House of the Dead 4 Special VR* from *Unknown Sources*. The first
   time, allow it access to all files, then start it again. Or grant access
   from a computer:

   ```
   adb shell appops set --uid org.lindbergh.hotd4sp.vr MANAGE_EXTERNAL_STORAGE allow
   ```

If the game is missing or is a different version, the app closes and explains
why in `Android/data/org.lindbergh.hotd4sp.vr/files/HOW-TO-ADD-THE-GAME.txt`.

## Controls

The trigger fires. Grip reloads, or point off the screen and pull the trigger.
Shake the gun when you're grabbed. A thumbstick click is Start, and coins are
automatic. At a branch, shoot one of the two boxes to choose the path. The left
menu button opens the settings.

## Source

`source-patches/` holds this mod's changes as two patches:

- `lindbergh-recomp-ports.patch` applies on top of lindbergh-recomp-ports at
  commit `de69b41f15bc0a3a3481029cea8f6b92da87664a`.
- `lindberghrecomp-runtime.patch` applies to its `lindberghrecomp` submodule
  at commit `d287a3c796dddf6cc4058f0994c66189afa25157`.

Build it as described in the upstream README. On Windows,
`source-patches/build-win.ps1 hotd4sp` builds it. Edit the paths at its top to
match your setup.

## Credits

- Port and runtime: [lialan/lindbergh-recomp-ports](https://github.com/lialan/lindbergh-recomp-ports),
  built on [sp00nznet](https://github.com/sp00nznet)'s
  [lindberghrecomp](https://github.com/sp00nznet/lindberghrecomp) and
  [pcrecomp](https://github.com/sp00nznet/pcrecomp). MIT License.
- VR mod: RionRage.

*The House of the Dead* is a trademark of SEGA. This project is not affiliated
with or endorsed by SEGA.
