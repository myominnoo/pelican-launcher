# Asset attribution

This file records the provenance and license of non-code assets shipped by Pelican Launcher. The
launcher source is MIT OR Apache-2.0; that does not automatically relicense trademarks or artwork.

## Pelican artwork

| Path | Description | Source and author | License |
|---|---|---|---|
| `assets/pelican-app-icons/*.png` | Engraved icons for Pelican Launcher, Pelican Down, Pelican Stats and Pelican Field | Original Pelican Suite artwork supplied by the project owner in this repository | Proprietary Pelican Suite artwork; used with the owner's permission; not covered by the code license |
| `assets/app-icon/pelican-launcher-*`, `assets/app-icon/hicolor/**/io.github.myominnoo.pelican-launcher.png` | Desktop package formats and sizes of the Pelican Launcher icon | Mechanically resized or packed from `assets/pelican-app-icons/pelican-launcher.png` by `packaging/icons.sh` | Same terms as the Pelican Launcher artwork |
| `website/assets/*.png` | Website copies of the four Pelican Suite icons | Copied from `assets/pelican-app-icons/` | Same terms as the corresponding Pelican artwork |

The Pelican name and icon artwork remain the property of their owner. Forks should replace them
unless they have permission to use them.

## Interface icons

| Path | Description | Source | License |
|---|---|---|---|
| `assets/ui-icons/arrow-*.svg`, `bell.svg`, `boxes.svg`, `check.svg`, `chevron-down.svg`, `download.svg`, `ellipsis.svg`, `grid-3x3.svg`, `layout-grid.svg`, `list.svg`, `minus.svg`, `paintbrush.svg`, `palette.svg`, `plus.svg`, `puzzle.svg`, `refresh-cw.svg`, `search.svg`, `settings.svg`, `sliders*.svg`, `square.svg`, `star.svg`, `x.svg`, `globe.svg` | General interface glyphs | Lucide 0.468.0 contributors; strokes normalized for the launcher | ISC; portions derived from Feather are MIT |
| `assets/ui-icons/apple.svg`, `windows.svg`, `linux.svg`, `freebsd.svg` | Platform marks shown in app details | Simple Icons 11.10.0 contributors | CC0 1.0; the product marks belong to their respective owners |
| `assets/social/github.svg`, `x.svg`, `youtube.svg`, `tiktok.svg`, `instagram.svg`, `discord.svg` | Social/service marks | Simple Icons contributors | CC0 1.0; the marks belong to their respective owners |
| `assets/social/linkedin.svg` | LinkedIn mark | Font Awesome Free 6.7.2 | CC BY 4.0; LinkedIn is a trademark of LinkedIn Corporation |
| `assets/social/globe.svg` | Website globe | Lucide contributors | ISC |

Service marks are used only to identify links or compatible clients.

## Fonts

| Path | Family | Author/source | License |
|---|---|---|---|
| `assets/fonts/Figtree-Variable.ttf` | Figtree | Figtree Project Authors, Google Fonts | SIL OFL 1.1 (`assets/fonts/OFL-Figtree.txt`) |
| `assets/fonts/Inter-Variable.ttf` | Inter | Inter Project Authors, Google Fonts | SIL OFL 1.1 (`assets/fonts/OFL-Inter.txt`) |
| `assets/fonts/Archivo-Variable.ttf` | Archivo | Archivo Project Authors, Google Fonts | SIL OFL 1.1 (`assets/fonts/OFL-Archivo.txt`) |
| `assets/fonts/GeistMono-Variable.ttf` | Geist Mono | Geist Project Authors, Google Fonts | SIL OFL 1.1 (`assets/fonts/OFL-GeistMono.txt`) |
| `docs/preview-fonts/*.ttf` | Preview-only fixture families | Google Fonts sources named by each file | SIL OFL 1.1; the adjacent `*-OFL.txt` files carry the terms |

The default egui font bundle also includes Noto Emoji, Ubuntu, Hack and egui-icons. Their notices
are preserved in [`NOTICE`](NOTICE) and in the dependency distributions.

## Compatible client marks

| Path | Owner | Purpose | Terms |
|---|---|---|---|
| `assets/agent-logos/claude.png` | Anthropic | Identifies Claude clients in optional connection settings | Product trademark; identification only |
| `assets/agent-logos/cursor.png` | Anysphere | Identifies Cursor in optional connection settings | Product trademark; identification only |
| `assets/agent-logos/lmstudio.png` | LM Studio | Identifies LM Studio in optional connection settings | Product trademark; identification only |

## Code heritage and dependencies

Pelican Launcher is based on the open-source ArtCraft Launcher architecture. Copyright and license
notices from that work and from Rust dependencies remain in [`NOTICE`](NOTICE),
[`LICENSE-MIT`](LICENSE-MIT) and [`LICENSE-APACHE`](LICENSE-APACHE). ArtCraft brand artwork is not
used by Pelican Launcher.
