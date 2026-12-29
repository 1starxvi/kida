<img src="icon.png" width="96" alt="Kida logo">

# Kida

Windows games, at home on your Mac.

**[Download Kida for Mac](https://github.com/1starxvi/kida/releases/latest/download/Kida.dmg)** or visit [kida.run](https://kida.run) (350 MB, Apple silicon, macOS 14 or later)

> [!NOTE]
> This is an early test version. Not every game runs, and very few have been tested so far.

## What it does

- Sets up Steam for Windows for you, then shows your games in one simple library
- **About this game** adds descriptions, genres, release dates, reviews and covers, even for games you add yourself
- **Auto-fix** notices when a game closes too early, tries the known fixes one by one and keeps the one that works
- **Will it run?** checks any Steam game before you install it and tells you why or why not
- **Setups** share your settings for a game as a link
- **Living library** plays a short silent preview when you stop on a cover
- **Make it smooth** tries different frame limits while you play and keeps the steadiest one
- **Smoother first matches**: prepares a game's graphics while it loads, so it stutters less the first time you play. Deadlock is the first game with it. Players can choose to share what their games need, so more games follow
- **More than one Steam account**, and each game can open with its own
- **Controller layouts** for each game: change buttons, dead zones, sensitivity and triggers, test and calibrate your controller, and let Kida switch layouts by itself
- **Quick launcher**: press Control-Option-K anywhere, type a game and press Return
- Couch mode with controller support
- Snapshots that copy a game with its mods and saves, so you can undo anything
- Mods from Thunderstore with mod profiles, clips of the last 30 seconds, live stats and session recaps
- Shows the game you're playing on Discord
- Updates itself: small downloads, only accepted when signed with Kida's own key, and it goes back to the old version if a new one doesn't start

## Kida+

The extras: living covers, clips, recaps, mod profiles and unlimited controller layouts with one for each game. They are free for everyone during early access. After that, [Kida+](https://kida.run/plus/) is a one-time purchase. You can already get it to support Kida. Everything that makes games run stays free.

## Opening it the first time

Apple hasn't checked this app yet, so your Mac will warn you.

1. Open `Kida.dmg` and drag Kida to Applications.
2. Open Kida. When your Mac says it can't be checked, click **Done**.
3. Go to **System Settings > Privacy & Security**, scroll down and click **Open Anyway**.

Kida then installs what it needs and opens Steam's sign-in window. You sign in to Steam itself, and Kida doesn't ask for your password.

## Open source parts

Kida runs games with [Wine](https://www.winehq.org) and [DXMT](https://github.com/3Shain/dxmt), both under the LGPL. This page has Kida's changes to them:

| Change | For |
|---|---|
| [`0001-winemac-dxmt-interface.patch`](changes/0001-winemac-dxmt-interface.patch) | Wine 11.23: lets DXMT draw into Wine's windows |
| [`0002-dxmt-restore-nan-varyings.patch`](changes/0002-dxmt-restore-nan-varyings.patch) | DXMT 0.81: fixes some color issues |
| [`0003-dxmt-frame-stats.patch`](changes/0003-dxmt-frame-stats.patch) | DXMT 0.81: live frame stats and frame limit |
| [`0004-winebus-controller-layouts.patch`](changes/0004-winebus-controller-layouts.patch) | Wine 11.23: controller layouts |
| [`0005-dxmt-shaders-ahead.patch`](changes/0005-dxmt-shaders-ahead.patch) | DXMT 0.81: prepares shaders while a game loads |

The complete source code for Wine, wine-staging and DXMT is attached to every [release](https://github.com/1starxvi/kida/releases). The `build` folder has the scripts used to build the changed parts. All licenses are in [`NOTICES.txt`](NOTICES.txt) and inside the app. Kida's own app code isn't published here.

Kida is not made or endorsed by Valve, Apple, Microsoft or Discord.
