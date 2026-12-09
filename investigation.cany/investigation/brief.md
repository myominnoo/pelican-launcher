# Brief

**Question:** Remove the Fonts feature, its app-level assets, and the Apps/Fonts toggle so the launcher shows apps only; rebuild and verify with rebuild_check.

**Purpose:** Simplify the launcher to the user's owned app catalog only.

**Targets:**
- /Users/myominnoo/Documents/GitHub/pelican-launcher

**Constraints:**
- Change the existing Rust app in this repository.
- Preserve typography assets required to render the UI unless they are specific to the removed Fonts catalog.
- Do not touch unrelated existing files.

**Done when:** The Fonts catalog/page and its preview assets are gone, the UI shows apps directly without an Apps/Fonts toggle, the project builds, and rebuild_check passes.
