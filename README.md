<p align="center">
  <img src="assets/pelican-app-icons/pelican-launcher.png" width="128" height="128" alt="Pelican Launcher icon: an engraved pelican protecting a nest on a violet tile">
</p>

<h1 align="center">Pelican Launcher</h1>

<p align="center">
  <b>Install, update and open the Pelican App Suite from one native launcher.</b><br>
  Pelican Down is available now. Pelican Stats and Pelican Field appear honestly as planned apps<br>
  until they publish releases. The same catalog also runs in a browser.
</p>

<p align="center">
  <img alt="Rust" src="https://img.shields.io/badge/app-Rust-b7410e?style=flat-square&logo=rust">
  <img alt="Windows, macOS, Linux and Web" src="https://img.shields.io/badge/Windows%20%C2%B7%20macOS%20%C2%B7%20Linux%20%C2%B7%20Web-5237d6?style=flat-square">
  <img alt="MIT or Apache 2.0" src="https://img.shields.io/badge/license-MIT%20OR%20Apache--2.0-333?style=flat-square">
</p>

<p align="center">
  <a href="https://myominnoo.github.io/pelican-launcher/"><b>Website</b></a> ·
  <a href="https://myominnoo.github.io/pelican-launcher/app/">Web launcher</a> ·
  <a href="https://github.com/myominnoo/pelican-launcher/releases">Desktop releases</a> ·
  <a href="https://github.com/myominnoo/pelican-launcher/issues">Help and feedback</a>
</p>

## What is included

Pelican Launcher has three parts that share one catalog and one interface system:

- **Desktop launcher:** a native Rust/egui app for Windows, macOS and Linux. It finds installed
  Pelican apps, checks releases, downloads with progress, verifies checksums, installs supported
  package types and opens apps.
- **Web launcher:** the same Rust/egui catalog compiled to WebAssembly. It shows releases and the
  correct downloads for the visitor's platform, but it cannot inspect or change the computer.
- **Website:** a responsive, accessible introduction to the suite. It links into the web launcher
  and to desktop releases.

No Pelican account is required. The launcher has no analytics or advertising.

## The suite

| | App | Purpose | Availability |
|:-:|---|---|---|
| <img src="assets/pelican-app-icons/pelican-down.png" width="42" height="42" alt=""> | **Pelican Down** | Native download manager | Available from [`myominnoo/pelican-down`](https://github.com/myominnoo/pelican-down) |
| <img src="assets/pelican-app-icons/pelican-stats.png" width="42" height="42" alt=""> | **Pelican Stats** | Statistical analysis | Planned |
| <img src="assets/pelican-app-icons/pelican-field.png" width="42" height="42" alt=""> | **Pelican Field** | Forms and field data collection | Planned |

Planned apps stay visible so the suite has a stable shape, but the interface says **Coming soon**.
It never presents a missing release as installable.

## Using the desktop launcher

1. Open Pelican Launcher. It scans the normal application folders and checks each app's GitHub
   releases in the background.
2. Use **Search** to find an app. Switch between grid and table layouts when you want more or less
   detail.
3. Select **Install** for an available app. The launcher chooses the package for the current OS and
   CPU, downloads it, and checks its SHA-256 against the release's `SHA256SUMS.txt`.
4. Select **Open** after the app is detected. When a newer release exists, the action changes to
   **Update**.
5. Open **Settings** to choose system, light or dark appearance; update frequency; notifications;
   storage locations; and start-at-login behavior.

### Current platform behavior

| Platform | Preferred release | Install behavior |
|---|---|---|
| Windows 10/11 | `.msi`, then portable `.zip` | Runs the verified installer or manages the portable copy |
| macOS 11+ | universal `.dmg` | Opens an already installed app; until Pelican publishes a Developer ID identity, new installs link to the verified release instead of silently trusting an unsigned disk image |
| Linux | `.deb`, `.rpm`, Flatpak, AppImage, then `.tar.gz` | Uses the best package supported by the distribution, with a per-user fallback |

The macOS limitation is deliberate. A package that the launcher cannot authenticate is not shown as
a successful automated installation.

## Updates and download safety

Release metadata comes from the app's pinned GitHub repository. A selected asset must belong to the
selected release, its file name must be safe, and the downloaded bytes must match the published
SHA-256. A failed verification deletes the temporary download and reports the problem.

The first suite app is pinned to `myominnoo/pelican-down`. Future apps should be added to the
checked-in catalog only after their repository, application identity, icons and package names are
settled.

The launcher never uses a release URL supplied by an arbitrary catalog entry. File access through
the automation entry point is restricted to the read and write roots explicitly provided at start.

## Data and privacy

The desktop app stores settings, release cache, downloads and install records under the platform's
per-user data folders:

| Platform | Data folder |
|---|---|
| Windows | `%LOCALAPPDATA%\Pelican Launcher` |
| macOS | `~/Library/Application Support/Pelican Launcher` |
| Linux | `$XDG_DATA_HOME/pelican-launcher`, usually `~/.local/share/pelican-launcher` |

Temporary release data uses the matching cache folder. A `portable.txt` file beside the executable
keeps data in `PelicanLauncherData` beside that executable. Logs are under the data folder's `logs/`
directory and rotate across recent runs.

Pelican Launcher contacts:

- GitHub's API and release file hosts for app versions and downloads;
- the Pelican Launcher Pages site for the optional hosted catalog once a signed catalog is
  published;
- no advertising, telemetry or user-profile service.

## Website and GitHub Pages

The public website is designed for the project URL:

<https://myominnoo.github.io/pelican-launcher/>

The browser launcher lives at:

<https://myominnoo.github.io/pelican-launcher/app/>

The `Website` GitHub Actions workflow builds the WASM launcher with relative project paths, combines
it with `website/`, and deploys the result with GitHub Pages. After the first push:

1. Open the repository on GitHub.
2. Choose **Settings → Pages**.
3. Set **Source** to **GitHub Actions**.
4. Run the **Website** workflow, or push a change to `main`.

Publishing is intentionally not performed by a local build or test command.

## Build from source

### Requirements

- Rust 1.95 or newer.
- Native windowing development libraries on Linux.
- `wasm32-unknown-unknown` and Trunk 0.21.14 for the browser build.

On Ubuntu or Debian:

```sh
sudo apt install libxkbcommon-dev libwayland-dev libx11-dev libxrandr-dev libxi-dev libgl1-mesa-dev
```

Build and test the native launcher:

```sh
git clone https://github.com/myominnoo/pelican-launcher
cd pelican-launcher
cargo run --release -p artcraft-launcher
cargo test -p artcraft-launcher-core
cargo test -p artcraft-launcher-ui-egui
cargo test -p artcraft-launcher-native
```

The internal Cargo package names remain compatible with the Rust launcher foundation this project
uses; the application name, identities, catalog and user-facing storage are Pelican Launcher.

Build the web launcher without starting a server:

```sh
rustup target add wasm32-unknown-unknown
cargo install trunk --locked --version 0.21.14
cd apps/artcraft-launcher-web
trunk build --release --cargo-profile wasm-release --public-url /pelican-launcher/app/
```

The output is written to `dist/web/`. The repository-wide quality gate is:

```sh
cargo xtask ci
```

It runs formatting, Clippy, tests and the WASM check. Packaging scripts live in `packaging/`.

## Project layout

| Area | Responsibility |
|---|---|
| `crates/core` | WASM-safe catalog, versions, release parsing, platform and asset choice |
| `crates/native` | Desktop HTTP, app detection, download, verification, installation and process launch |
| `crates/ui-egui` | Shared accessible egui interface, themes, catalog views and settings |
| `apps/artcraft-launcher` | Desktop shell, window, tray/menu-bar behavior and notifications |
| `apps/artcraft-launcher-web` | WebAssembly host for the shared interface |
| `website` | Static landing site published at the Pages root |
| `assets/pelican-app-icons` | Pelican-owned launcher and suite icons |
| `packaging` | Windows, macOS, Linux, FreeBSD and web packaging |
| `xtask` | Reproducible workspace checks and packaging helpers |

`core` has no dependency on another workspace crate. `native` depends on `core`; the shared UI
depends on `core` and reaches native behavior only through its backend protocol.

## Design and accessibility

The interface follows a compact desktop launcher pattern: branded header, global search, explicit
catalog filters, grid/table views, direct primary actions and a persistent status area. Pelican's
own violet and blue palette, engraved icons and wordmark replace the reference project's brand.

Keyboard focus is real egui focus rather than a painted substitute. Controls expose accessible
names and roles through AccessKit, focus remains visible in both themes, reduced-motion preferences
are respected, and the website includes a skip link and responsive layouts. Text and control colors
are chosen for WCAG 2.2 AA contrast.

## Adding another Pelican app

1. Add the owned 384×384 PNG to `assets/pelican-app-icons/` and record its provenance in
   `ATTRIBUTION.md`.
2. Add an `[[apps]]` record to `crates/core/assets/launcher-catalog.toml` with its pinned repository,
   bundle ID, binary name, desktop categories, colors and icon SHA-256.
3. Publish packages with unambiguous OS and CPU names plus `SHA256SUMS.txt` in the same GitHub
   release.
4. Add an editorial details entry only when the app is real. Until a release exists, keep the
   status and website copy explicitly planned.
5. Run the core, native, shared UI and WASM checks.

Do not add an app by accepting a repository name from a remote response. Repository and package
identities are trust decisions and stay pinned in the source catalog.

## Releasing

Before the first desktop release, replace the inherited release workflow with signing credentials
and package identities owned by the Pelican project. Do not reuse another project's signing keys,
services or trademarks.

For a release-ready checkout:

1. Update `[workspace.package].version` in `Cargo.toml`.
2. Run `cargo xtask ci` and the platform packaging checks.
3. Build packages on their target systems and publish `SHA256SUMS.txt` beside them.
4. Review the unsigned/signed behavior on Windows and macOS and describe it accurately in the
   release notes.
5. Tag the exact checked commit only after the artifacts and checks are ready.

## Troubleshooting

- **An app says Coming soon:** its pinned repository has no compatible published release yet.
- **No install button on macOS:** the release does not yet have the Developer ID identity pinned by
  the launcher. Use the release page and follow the app's own first-open instructions.
- **A download fails verification:** do not bypass the check. Confirm the release includes the
  checksum file and that it names the exact asset.
- **GitHub rate limit:** wait for the reset time shown in the launcher. Cached information remains
  visible where it is still safe to use.
- **The website is 404:** select GitHub Actions as the Pages source, then run the Website workflow.

## Current status

The native and browser launchers, Pelican catalog, owned icons, landing website and Pages deployment
are present. Pelican Down is the only available suite app today. Pelican Stats and Pelican Field are
planned. Desktop release signing, macOS notarization and Pelican-owned release automation still need
to be configured before the first public desktop release.

## License and assets

The code is available under MIT or Apache-2.0, at your option. Third-party notices and font/icon
licenses are recorded in [`ATTRIBUTION.md`](ATTRIBUTION.md) and [`NOTICE`](NOTICE).

The Pelican name and engraved Pelican Suite artwork belong to their owner. The files in
`assets/pelican-app-icons/` are not relicensed by the source-code license; see their accompanying
license notice.
