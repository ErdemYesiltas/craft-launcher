<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="assets/brand/studiocraft-logo-white.svg">
    <img alt="StudioCraft" src="assets/brand/studiocraft-logo.svg" width="320">
  </picture>
</p>

<p align="center">
  <img src="assets/app-icon/hicolor/256x256/apps/io.github.erdemyesiltas.studiocraft.png" width="128" height="128" alt="StudioCraft icon: four tiles on a violet-to-teal square">
</p>

<h1 align="center">StudioCraft</h1>

<p align="center">
  <b>One place to install, update and open every app in the Craft App Suite, in pure Rust.</b><br>
  PhotoCraft, LightCraft, FilmCraft, DesignCraft, VectorCraft, PdfCraft, EffectCraft, AniCraft, WordCraft,<br>
  DeckCraft, GridCraft, CADCraft, SoundCraft, FigCraft, Craft Anything, TextureCraft, MaterialCraft and the community apps SolidCraft, MailCraft and NoteCraft: the right build for your computer, kept up to date.
</p>

<p align="center">
  <img alt="100% Rust" src="https://img.shields.io/badge/100%25-Rust-b7410e?style=flat-square&logo=rust">
  <img alt="macOS · Windows · Linux · FreeBSD · Web" src="https://img.shields.io/badge/macOS%20%C2%B7%20Windows%20%C2%B7%20Linux%20%C2%B7%20FreeBSD%20%C2%B7%20Web-native-26282e?style=flat-square">
  <img alt="License: MIT OR Apache-2.0" src="https://img.shields.io/badge/license-MIT%20%2F%20Apache--2.0-3a3a3a?style=flat-square">
  <img alt="Status: early alpha" src="https://img.shields.io/badge/status-early%20alpha-d69e2e?style=flat-square">
</p>

> [!NOTE]
> StudioCraft is based on ArtCraft Launcher by the ArtCraft team
> ([storytold/craft-launcher](https://github.com/storytold/craft-launcher)). It is an independent
> fork, not made or endorsed by the ArtCraft team.

<p align="center">
  <a href="#what-it-does">What it does</a> ·
  <a href="#features">Features</a> ·
  <a href="#downloads">Downloads</a> ·
  <a href="#build-from-source">Build from source</a> ·
  <a href="#the-craft-app-suite">Craft App Suite</a>
</p>

## What it does

The Craft apps each ship their own builds for every platform. StudioCraft saves you from
hunting through a dozen release pages: it lists every app in the suite, shows which ones you have
and which version, installs the right build for your operating system and processor, and tells
you when an update is out. It is a small native app that can sit in your menu bar or system tray.

## Features

<table>
  <tr>
    <td width="33%" valign="top">
      <h3>📦 Install in one click</h3>
      Picks the right download for your OS and CPU (DMG, MSI, AppImage, .deb, .rpm and more), checks it against the release's SHA-256 checksums and installs it.
    </td>
    <td width="33%" valign="top">
      <h3>🔄 Stay up to date</h3>
      Checks each app's GitHub releases and updates the ones you have. A notification tells you when there's something new.
    </td>
    <td width="33%" valign="top">
      <h3>🧭 Always at hand</h3>
      Opens any Craft app from one window, or from the tray and menu-bar icon. Native egui, no Electron, no web view.
    </td>
  </tr>
</table>

The **Fonts** page is Craft Font Manager: browse the Google Fonts and Noto collections (and index
URLs you add), preview families in their own faces, and install them into the font store every Craft
app reads. Font files download only after you allow font downloads in Settings or confirm an
install. Previews come from a font preview server; Settings can change the server or turn previews
off.

The desktop Extensions page browses public projects on craft.ing. Open a listing to see the publisher’s project page.
The browser build offers the app catalog, platform downloads and a link to craft.ing. The Fonts library runs on desktop.

## Interface languages

The interface is in English, Bosnian (Bosanski), Brazilian Portuguese (Português (Brasil)), Czech
(Čeština), French (Français), Georgian (ქართული), German (Deutsch), Hungarian (Magyar), Japanese
(日本語), Polish (Polski), Russian (Русский), Simplified Chinese (简体中文), Traditional Chinese
(繁體中文), Spanish (Español) or Ukrainian (Українська). **Auto**, the default, follows the system or
browser language; **Settings → Language** picks one and switches at once, and the choice is kept
between runs. Bosnian locales (`bs`, `bs-BA`, `bs_BA.UTF-8`…) select Bosnian, Czech ones (`cs-CZ`,
`cs_CZ.UTF-8`…) Czech, Georgian ones (`ka`, `ka-GE`, `ka_GE.UTF-8`…) Georgian, German ones (`de-DE`,
`de-AT`, `de-CH`, `de_DE.UTF-8`…) German, French ones (`fr-FR`, `fr-CA`…) French, Hungarian ones
(`hu`, `hu-HU`, `hu_HU.UTF-8`…) Hungarian, Japanese ones (`ja`, `ja-JP`, `ja_JP.UTF-8`…) Japanese,
Polish ones (`pl`, `pl-PL`, `pl_PL.UTF-8`) Polish, Ukrainian ones (`uk`, `uk-UA`, `uk_UA.UTF-8`…)
Ukrainian, Spanish ones (`es-ES`, `es-MX`, `es-419`…) Spanish, and Portuguese ones (`pt-BR`, and
`pt-PT` too, for now) Brazilian Portuguese. Simplified Chinese locales (`zh-CN`, `zh-SG`, `zh-Hans`,
and POSIX forms such as `zh_CN.UTF-8`) select Simplified Chinese; Traditional Chinese ones (`zh-TW`,
`zh-HK`, `zh-MO`, `zh-Hant`, and POSIX forms such as `zh_TW.UTF-8`) select Traditional Chinese, with
an explicit script winning over the region. To try a language without changing the setting, start
the desktop app with `STUDIOCRAFT_LOCALE=pt-BR`, or add `?lang=ru` to the web address.

The CJK languages are drawn with the system's own CJK font (Hiragino Sans or PingFang on macOS,
Yu Gothic, Meiryo or Microsoft YaHei on Windows, Noto Sans CJK, IPA, Takao or WenQuanYi on Linux and
FreeBSD); Traditional Chinese prefers an installed Noto Sans CJK TC, then PingFang TC, Microsoft
JhengHei or MingLiU. Georgian is drawn the same way, with the system's Georgian font (SF Georgian or
Arial Unicode on macOS, Sylfaen on Windows, Noto Sans Georgian or DejaVu Sans on Linux and FreeBSD).
Where the system has no font for one, and in the web version, the interface stays in English and
Settings says why. Product names and release notes stay as published; text without a translation
falls back to English. See [`docs/localization-zh-hant.md`](docs/localization-zh-hant.md) for the
Traditional Chinese catalog and font details.

## Where apps are installed

StudioCraft installs each app where your system normally keeps applications, using the
app's official release package, so an app installed by the launcher is the same as one you
installed by hand (and the launcher finds apps you installed yourself):

| System | Where | How |
|---|---|---|
| macOS | `/Applications/<App>.app` | Copied from the signed, notarized release DMG |
| Windows | `C:\Program Files\ArtCraft\<App>` (`Program Files (x86)` for a 32-bit build) | The release MSI, through Windows Installer, for everyone on the computer (with Start menu entry and Apps & features entry). Windows asks for administrator permission for each new install. An app already installed for your account only (`%LOCALAPPDATA%\Programs\ArtCraft\<App>`) keeps its folder and scope when updated; to move it, uninstall it and install it again |
| Linux | `/usr/bin`, `/usr/share/applications` | The release `.deb` (apt) or `.rpm` (dnf, zypper), with your system's password prompt. Without those, a Flatpak, or an AppImage in `~/Applications` |
| Linux, inside the launcher's Flatpak, with no Flatpak on the host | `~/.var/app/io.github.erdemyesiltas.studiocraft/data/studiocraft/apps/<app>` | The release tarball, unpacked into the launcher's own folder and run inside the same sandbox, with its settings in a `home/` folder beside it. Nothing is installed on the host, and each app's configuration stays in the sandbox |
| FreeBSD | `/usr/local` | The release tree, with a password prompt (polkit); `~/.local` when polkit isn't installed |

StudioCraft keeps itself current too: when a new version is out, **Update and restart**
downloads it, verifies it, puts it where this copy is installed (the `.app`, the Windows Installer
package or portable folder, the AppImage, or the `.deb`/`.rpm`) and reopens it.

Updates use the same format an app was installed with. Every download is checked against the
release's published SHA-256 before it is installed, and a running app is never replaced.

The launcher writes its log to `logs/studiocraft.log` in its data folder
(`~/.local/share/studiocraft` on Linux, `~/Library/Application Support/StudioCraft`
on macOS, `%LOCALAPPDATA%\StudioCraft` on Windows, `StudioCraftData` beside the
portable zip's executable) and keeps the previous two runs as `studiocraft.1.log` and
`studiocraft.2.log`. `RUST_LOG` changes what it records (`debug`, `info,zbus=warn`, …).

## Downloads

> [!NOTE]
> This fork doesn't publish releases yet; [build from source](#build-from-source) for now. The
> file names below are what its releases will look like.

Download the build for your computer from the [latest release](https://github.com/ErdemYesiltas/craft-launcher/releases/latest), or browse [all releases](https://github.com/ErdemYesiltas/craft-launcher/releases). Every release has a `SHA256SUMS.txt` to check the files against. `<ver>` is the version number, for example `0.1.0`.

**Windows** (10 and 11)

| File | What it is |
|---|---|
| `studiocraft-<ver>-windows-x64.msi` | Installer for most PCs (Intel and AMD, 64-bit). Installs for the current user, no admin rights needed |
| `studiocraft-<ver>-windows-arm64.msi` | Installer for Windows on Arm (Snapdragon and other Arm PCs) |
| `studiocraft-<ver>-windows-x86.msi` | Installer for 32-bit Windows |
| `studiocraft-<ver>-windows-{x64,arm64,x86}-portable.zip` | No install: unzip and run `studiocraft.exe`. Keeps its settings in the folder |

**macOS** (11 Big Sur or later)

| File | What it is |
|---|---|
| `studiocraft-<ver>-macos-universal.dmg` | Universal app for Apple silicon and Intel Macs. Drag StudioCraft to Applications |

**Linux** (x86_64 and aarch64; glibc 2.35 or newer, e.g. Ubuntu 22.04+, Debian 12+, Fedora 36+)

| File | What it is |
|---|---|
| `studiocraft-<ver>-linux-{x86_64,aarch64}.AppImage` | Runs on almost any distro without installing; `chmod +x` and run. The `.AppImage.zsync` beside it lets AppImageUpdate fetch only what changed |
| `studiocraft-<ver>-linux-{x86_64,aarch64}.deb` | Debian, Ubuntu, Mint, Pop!_OS: `sudo apt install ./studiocraft-…deb` |
| `studiocraft-<ver>-linux-{x86_64,aarch64}.rpm` | Fedora, openSUSE, RHEL: `sudo dnf install ./studiocraft-…rpm` |
| `studiocraft-<ver>-linux-{x86_64,aarch64}.flatpak` | Flatpak bundle: `flatpak install --user studiocraft-…flatpak`. Inside the sandbox the launcher installs apps as Flatpaks on the host through `flatpak-spawn --host`; where the host has no Flatpak it falls back to each app's release tarball, unpacked and run inside the sandbox with the app's settings kept in it. Either way it can only reach the host as far as that permission allows; the AppImage, .deb and .rpm builds are the recommended way to run the launcher on Linux |
| `studiocraft-<ver>-linux-{x86_64,aarch64}.tar.gz` | Plain tree (`bin/`, `share/`) for everyone else and for scripts |

RISC-V (riscv64): `studiocraft-<ver>-linux-riscv64.{deb,rpm,tar.gz}`, built against Ubuntu 24.04 (needs glibc 2.39+).

The tray icon uses the StatusNotifierItem standard: KDE, Xfce, Cinnamon and most other desktops show it; on GNOME install the AppIndicator extension.

**FreeBSD** (14, x86_64)

| File | What it is |
|---|---|
| `studiocraft-<ver>-freebsd-x86_64.tar.gz` | A tree laid out like `/usr/local` |

```sh
pkg install libxkbcommon wayland libX11 libXcursor libXrandr libXi libxcb mesa-libs vulkan-loader fontconfig freetype2
tar -xzf studiocraft-<ver>-freebsd-x86_64.tar.gz --strip-components 1 -C /usr/local
studiocraft
```

**Web (WebAssembly)**

| File | What it is |
|---|---|
| `studiocraft-web-<ver>.zip` | The catalog as a static site you can host anywhere; see [`packaging/web/README.md`](packaging/web/README.md) |

## Build from source

You need a recent stable Rust (1.90 or newer). On Linux, install the windowing headers first
(Debian/Ubuntu: `sudo apt install libxkbcommon-dev libwayland-dev libx11-dev libxrandr-dev libxi-dev libgl1-mesa-dev`).

```sh
git clone https://github.com/ErdemYesiltas/craft-launcher
cd craft-launcher
cargo run --release -p studiocraft   # the desktop app
cargo xtask ci                             # fmt, clippy, tests and the wasm check
```

The web version builds with [trunk](https://trunk-rs.github.io/trunk/):

```sh
rustup target add wasm32-unknown-unknown
cd apps/studiocraft-web && trunk serve
```

### Nix (experimental)

`flake.nix` gives a dev shell (`nix develop`, then the cargo commands above) and a package:

```sh
nix run github:ErdemYesiltas/craft-launcher
```

On NixOS this uses the system's graphics drivers. On other distros, a Nix-built program can't load
the host's GPU drivers, so the window may fail to open. Run it through
[nixGL](https://github.com/nix-community/nixGL) instead (NVIDIA needs nixGL's matching NVIDIA
variant), or use the AppImage, `.deb` or `.rpm` release:

```sh
nix run --impure github:nix-community/nixGL -- nix run github:ErdemYesiltas/craft-launcher
```

### Installing your own builds

To install and update the Craft apps from checkouts on your machine instead of GitHub, clone them
next to this repo (`../photocraft`, `../wordcraft`, …) and run:

```sh
cargo xtask local sync      # git pull every app, build and package each new version into ../local-mirror
cargo xtask local serve     # serve the builds and a release feed on http://127.0.0.1:8787/
STUDIOCRAFT_DOWNLOAD_BASE=http://127.0.0.1:8787/ cargo run --release -p studiocraft --features local-mirror
```

Run `sync` again whenever you want updates, or let the server do it: `cargo xtask local serve
--sync-every 1h` pulls and builds on that interval while it serves. An app is rebuilt when its
checkout's version isn't in the mirror yet (`--rebuild` forces it), and the launcher's next check
picks it up. Add `--every-commit` to build every new commit instead, as a dev version between
releases (`0.4.0` builds as `0.4.1-dev.<commit time>`), which the launcher offers as an update. While
`STUDIOCRAFT_DOWNLOAD_BASE` is set (loopback addresses only), the launcher asks only the
mirror, never GitHub. Only builds with the `local-mirror` feature read it; releases never have it. `cargo xtask local help` lists the options (`--only`, `--no-pull`, `--arch`, …).

New contributors and AI agents: start with [`AGENTS.md`](AGENTS.md). Release packaging lives in
[`packaging/`](packaging/) and [`.github/workflows/release.yml`](.github/workflows/release.yml).

> [!IMPORTANT]
> **Status:** StudioCraft is new and in early alpha. Expect rough edges, and please file
> [issues](https://github.com/ErdemYesiltas/craft-launcher/issues) (include your OS, which app you
> were installing and the launcher's log file).

## The Craft App Suite

StudioCraft installs the **Craft App Suite**: free, open-source creative tools from the
[ArtCraft](https://getartcraft.com/) team, each written from scratch in Rust and each able to
stand on its own.

|                                                                                                                                                                                            | App                 | What it's for                                         | Code                                                  | Learn more                                                 |
|:------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------:|:--------------------|:------------------------------------------------------|:------------------------------------------------------|:-----------------------------------------------------------|
| <img src="https://raw.githubusercontent.com/storytold/photocraft/main/assets/app-icon/hicolor/64x64/apps/ai.storyteller.photocraft.png" alt="" width="32" height="32">                     | **PhotoCraft**      | Image editing: layers, masks, type and real PSD files | [GitHub](https://github.com/storytold/photocraft)     | [Website](https://getartcraft.com/apps/photocraft)         |
| <img src="https://raw.githubusercontent.com/storytold/vectorcraft/main/assets/app-icon/hicolor/64x64/apps/ai.storyteller.vectorcraft.png" alt="" width="32" height="32">                   | **VectorCraft**     | Vector illustration                                   | [GitHub](https://github.com/storytold/vectorcraft)    | [Website](https://getartcraft.com/apps/vectorcraft)        |
| <img src="https://raw.githubusercontent.com/storytold/filmcraft/main/assets/app-icon/hicolor/64x64/apps/ai.storyteller.filmcraft.png" alt="" width="32" height="32">                       | **FilmCraft**       | Video editing, color and sound                        | [GitHub](https://github.com/storytold/filmcraft)      | [Website](https://getartcraft.com/apps/filmcraft)          |
| <img src="https://raw.githubusercontent.com/storytold/lightcraft/main/assets/app-icon/hicolor/64x64/apps/ai.storyteller.lightcraft.png" alt="" width="32" height="32">                     | **LightCraft**      | Photo library and raw development                     | [GitHub](https://github.com/storytold/lightcraft)     | [Website](https://getartcraft.com/apps/lightcraft)         |
| <img src="https://raw.githubusercontent.com/storytold/pdfcraft/main/assets/app-icon/hicolor/64x64/apps/ai.storyteller.pdfcraft.png" alt="" width="32" height="32">                         | **PdfCraft**        | Reading, organizing and protecting PDFs               | [GitHub](https://github.com/storytold/pdfcraft)       | [Website](https://getartcraft.com/apps/pdfcraft)           |
| <img src="https://raw.githubusercontent.com/storytold/effectcraft/main/assets/app-icon/hicolor/64x64/apps/ai.storyteller.effectcraft.png" alt="" width="32" height="32">                   | **EffectCraft**     | Motion graphics and visual effects                    | [GitHub](https://github.com/storytold/effectcraft)    | [Website](https://getartcraft.com/apps/effectcraft)        |
| <img src="https://raw.githubusercontent.com/storytold/AniCraft/main/assets/app-icon/hicolor/64x64/apps/ai.storyteller.anicraft.png" alt="" width="32" height="32">                         | **AniCraft**        | 2D vector animation                                   | [GitHub](https://github.com/storytold/AniCraft)       | [Project page](https://github.com/storytold/anicraft)     |
| <img src="https://raw.githubusercontent.com/storytold/designcraft/main/assets/app-icon/hicolor/64x64/apps/ai.storyteller.designcraft.png" alt="" width="32" height="32">                   | **DesignCraft**     | Page layout and publishing                            | [GitHub](https://github.com/storytold/designcraft)    | [Website](https://getartcraft.com/apps/designcraft)        |
| <img src="https://raw.githubusercontent.com/storytold/figcraft/main/assets/app-icon/hicolor/64x64/apps/ai.storyteller.figcraft.png" alt="" width="32" height="32">                         | **FigCraft**        | Interface design and prototyping                      | [GitHub](https://github.com/storytold/figcraft)       | [Website](https://getartcraft.com/apps/figcraft)           |
| <img src="https://raw.githubusercontent.com/storytold/wordcraft/main/assets/app-icon/hicolor/64x64/apps/ai.storyteller.wordcraft.png" alt="" width="32" height="32">                       | **WordCraft**       | Word processing and documents                         | [GitHub](https://github.com/storytold/wordcraft)      | [Website](https://getartcraft.com/apps/wordcraft)          |
| <img src="https://raw.githubusercontent.com/storytold/soundcraft/main/assets/app-icon/hicolor/64x64/apps/ai.storyteller.soundcraft.png" alt="" width="32" height="32">                     | **SoundCraft**      | Audio recording and editing                           | [GitHub](https://github.com/storytold/soundcraft)     | [Website](https://getartcraft.com/apps/soundcraft)         |
| <img src="https://raw.githubusercontent.com/storytold/deckcraft/main/assets/app-icon/hicolor/64x64/apps/ai.storyteller.deckcraft.png" alt="" width="32" height="32">                       | **DeckCraft**       | Presentations and slide decks                         | [GitHub](https://github.com/storytold/deckcraft)      | [Website](https://getartcraft.com/apps/deckcraft)          |
| <img src="https://raw.githubusercontent.com/storytold/cadcraft/main/assets/app-icon/hicolor/64x64/apps/ai.storyteller.cadcraft.png" alt="" width="32" height="32">                         | **CADCraft**        | Computer-aided design                                 | [GitHub](https://github.com/storytold/cadcraft)       | [Website](https://getartcraft.com/apps/cadcraft)           |
| <img src="https://raw.githubusercontent.com/storytold/gridcraft/main/assets/app-icon/hicolor/64x64/apps/ai.storyteller.gridcraft.png" alt="" width="32" height="32">                       | **GridCraft**       | Spreadsheets and data                                 | [GitHub](https://github.com/storytold/gridcraft)      | [Website](https://getartcraft.com/apps/gridcraft)          |
| <img src="https://raw.githubusercontent.com/storytold/texturecraft/main/assets/app-icon/hicolor/64x64/apps/ai.storyteller.texturecraft.png" alt="" width="32" height="32">                 | **TextureCraft**    | 3D texture painting                                   | [GitHub](https://github.com/storytold/texturecraft)   | [Website](https://getartcraft.com/apps/texturecraft)       |
| <img src="https://raw.githubusercontent.com/storytold/materialcraft/main/assets/app-icon/hicolor/64x64/apps/ai.storyteller.materialcraft.png" alt="" width="32" height="32">               | **MaterialCraft**   | Procedural material design                            | [GitHub](https://github.com/storytold/materialcraft)  | [Website](https://getartcraft.com/apps/materialcraft)      |
| <img src="https://raw.githubusercontent.com/storytold/craft-anything/main/assets/app-icon/hicolor/64x64/apps/ai.storyteller.craft-anything.png" alt="" width="32" height="32">             | **Craft Anything**  | See how any software works, then build your own       | [GitHub](https://github.com/storytold/craft-anything) | [Website](https://getartcraft.com/apps/craft-anything)     |
| <img src="https://raw.githubusercontent.com/tangency-labs/solidcraft/main/assets/icons/app/linux/exports/hicolor/64x64/apps/io.tangencylabs.solidcraft.png" alt="" width="32" height="32"> | **SolidCraft**      | Parametric 3D CAD by Tangency Labs (community app)    | [GitHub](https://github.com/tangency-labs/solidcraft) |                                                            |
| <img src="https://raw.githubusercontent.com/UCS-Care-Group/mailcraft/main/assets/app-icon/hicolor/64x64/apps/io.github.billsecond.mailcraft.png" alt="" width="32" height="32"> | **MailCraft** | Mail, calendar and contacts by UCS Labs (community app) | [GitHub](https://github.com/UCS-Care-Group/mailcraft) | [Website](https://mailcraft.work) |
| <img src="https://getartcraft.com/launcher-app-icons/notecraft-d0f570ddb8d9509760631a429bd14b2fa9ebc71bbfeb8321d6d11747cf4676c9.png" alt="" width="32" height="32"> | **NoteCraft** | Local-first notes with canvas pages and OneNote import by AlienTech Software (community app; macOS: open-only until Developer ID signed) | [GitHub](https://github.com/AlienTechSoftware/notecraft) | |

The apps' own community lives at [getartcraft.com](https://getartcraft.com/) and on the
ArtCraft [Discord](https://discord.gg/artcraft).

---

## Thanks

The community built launchers for the Craft App Suite before ArtCraft Launcher, which StudioCraft is
based on, and it learned a lot from them. Thank you to their authors:

| Project | Author | What we learned from it |
|---|---|---|
| [ArtCraft Suite Updater](https://github.com/Lyraedan/ArtCraft-Suit-Updater) | [@Lyraedan](https://github.com/Lyraedan) | Noticing apps installed or removed outside the updater with a quiet background re-scan, detecting Arch and AUR installs through pacman, and a platform picker that lists the downloads for every OS |
| [craftcenter](https://github.com/avokadosauce/craftcenter) | [@avokadosauce](https://github.com/avokadosauce) | Finding the latest release without spending API quota (the `releases/latest` redirect plus `SHA256SUMS.txt`), and verifying every file |
| [CRAFTSPACE](https://github.com/emircesur/CRAFTSPACE) | [@emircesur](https://github.com/emircesur) | Adopting apps that were already installed, falling back gracefully when GitHub rate-limits, background update notifications |
| [GetCraft](https://github.com/mbirnbach/getcraft) | [@mbirnbach](https://github.com/mbirnbach) | Picking the right download for each OS and CPU, recognising Windows Installer and macOS installs, a native Rust/egui launcher |
| [CraftHub](https://github.com/CraftHubLauncher/CraftHub) | [CraftHubLauncher](https://github.com/CraftHubLauncher) | Strict checks on where downloads come from, clear rate-limit messages, never replacing an app while it runs |
| [artcraft-suite](https://github.com/erikerikerik/artcraft-suite) | [@erikerikerik](https://github.com/erikerikerik) | ETag-cached release checks and installs that recover cleanly from interruptions |
| [Craft Apps Launcher & Installer](https://github.com/ZifuM/Craft-apps-launcher-installer) | [@ZifuM](https://github.com/ZifuM) | Release-page fallbacks and starting AppImage apps with a clean environment |
| [ArtCraft Launcher](https://github.com/EricVogt93/artcraft-launcher) | [@EricVogt93](https://github.com/EricVogt93) | Desktop integration for AppImages and a careful self-update design |
| [LandingCraft](https://github.com/rallegretti/LandingCraft) | [@rallegretti](https://github.com/rallegretti) | Working with the Windows Installer directly and offering stable releases only |
| [Craft Apps Manager](https://github.com/CryptoKey98/craft-apps-manager) | [@CryptoKey98](https://github.com/CryptoKey98) | Scheduled background update checks and per-app launch options |
| [ArtCraft Hub Launcher](https://github.com/tinyplayerss/artcraft-hub-launcher) | [@tinyplayerss](https://github.com/tinyplayerss) | A friendly, one-window hub for the whole suite |
| [CraftHub](https://github.com/MegaTheLEGEND/CraftHub) | [@MegaTheLEGEND](https://github.com/MegaTheLEGEND) | Serving the apps' web builds from a self-hosted launcher |

## License and credits

StudioCraft is dual-licensed under [MIT](LICENSE-MIT) or [Apache-2.0](LICENSE-APACHE), at your option.
It is based on ArtCraft Launcher by the ArtCraft team: Copyright (c) 2026 ArtCraft Team and the
ArtCraft Launcher contributors, and the StudioCraft contributors. Required notices are in [NOTICE](NOTICE).

Bundled fonts, icons, images and other assets keep their own open licenses; each one is listed
with its author, source and license in [ATTRIBUTION.md](ATTRIBUTION.md).

The app icons of the Craft apps (`assets/app-icons/`) are each app's own icon, copied unmodified
from its repository and licensed like that app (MIT OR Apache-2.0).

The ArtCraft name, logo and marks are trademarks of the ArtCraft Team. This fork does not use
them: the StudioCraft logo and icon in [`assets/brand/`](assets/brand/) and
[`assets/app-icon/`](assets/app-icon/) are original artwork. "ArtCraft" appears here only to name
the upstream project and the publisher of the Craft apps.
