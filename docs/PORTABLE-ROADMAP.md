# Lastbook Portable — Development Roadmap

> Working branch: `portable-windows`. Upstream project: [Immortal-Protocols/lastbook](https://github.com/Immortal-Protocols/lastbook).
> Status: planning and initial setup, **not a working portable release**. Keep the fork's `main` branch aligned with upstream.

## Objective

Build a portable offline library for Windows 10/11 that uses an existing `LastbookData` directory without downloading it again. Optional components, including a local LLM and offline maps, must be configurable independently of the library and must not prevent ordinary reading when absent.

## Requirements

1. **Library:** Reuse the existing All library (approximately 307.36 GB and 52,235 files in the initial test dataset). Preserve PDF and video playback, ZIM reading, the catalog, search, and links to original sources.
2. **Portability:** Run from a USB drive regardless of its drive letter, without requiring the Lastbook installer. Verify Microsoft Edge WebView2 Runtime requirements and where application state is stored.
3. **Local LLM:** Answer questions using the library and cite sources. Users download model weights separately. The repository provides setup instructions, configuration, and code, **not model weights**. Evaluate smaller and larger models against available hardware.
4. **Offline European maps:** Use data licensed for offline use, starting with Czechia and expanding to other European regions. Evaluate the existing Lastbook map implementation and OSM/Geofabrik data with local vector tiles.
5. **User interface:** Provide clear navigation between the library, search, readers, videos, maps, Chat, and settings. Ensure a usable offline experience.
6. **Russian localization:** Prioritize the Russian UI, then Russian catalog metadata and search, followed by translations of selected materials. Preserve originals and translation provenance.

## Architecture and contribution principles

- Treat `LastbookData` as an independent user-owned directory. Preserve the existing dataset during initial experiments.
- Do not commit GGUF models, offline map tiles, caches, translated third-party materials, or other large data assets to Git.
- Retain and improve the existing RAG, search, and AI runner (`llm_local.py`, `assistant.py`, `retrieval.py`, `packaging/llm/`) instead of rebuilding these components from scratch.
- Do not extract, copy, or cache Mapy.com map tiles without separate authorization. Evaluate OSM/Geofabrik and comply with the ODbL and attribution requirements.
- Verify source material licenses before publishing translations or other derivative works.
- Maintain project and technical documentation, commit messages, and development notes in English. Russian localization applies to the application and library content, not the language of repository documentation.
- Develop on `portable-windows` and periodically incorporate upstream fixes from `main`.

## Milestones and acceptance criteria

### M0 — Fork and upstream smoke test

- [x] Create the `nickdemyancz/lastbook` fork.
- [x] Create the `portable-windows` working branch.
- [ ] Run the upstream application from source on Windows with `--data` pointing to the existing `LastbookData` directory.
- [ ] Verify PDF, MP4, ZIM, and basic search functionality.

### M1 — Portable Windows build

- [ ] Produce a Windows `onedir` build rather than an installer and test it on the primary computer.
- [ ] Resolve `LastbookData` relative to the launcher directory.
- [ ] Test with a different USB drive letter and another computer; identify external dependencies.

### M2 — Local LLM

- [ ] Validate the existing AI runner and manual GGUF model placement; document hardware requirements.
- [ ] Support configurable model selection and publish a user setup guide.
- [ ] Verify source citations and graceful operation when no model is installed.

### M3 — Offline maps

- [ ] Prototype an offline map of Czechia using appropriately licensed data.
- [ ] Verify licensing, attribution, and the display of roads, trails, points of interest, and terrain.
- [ ] Evaluate offline routing and expansion to other European countries separately.

### M4 — User interface and Russian localization

- [ ] Audit existing UI and localization resources.
- [ ] Add or improve Russian UI localization.
- [ ] Design translatable catalog metadata and Russian-language search.
- [ ] Maintain a translation register covering licenses, originals, versions, and translation provenance.

## Current limitations

No packaged executable, local LLM weights, map tiles, or changes to the user library are included in this initial setup. The [`portable/Start-Lastbook.cmd`](../portable/Start-Lastbook.cmd) launcher template requires a working `App/Lastbook.exe` build before it can launch the application. See the [portable setup guide](../portable/README.md).

## References

- [Upstream README](https://github.com/Immortal-Protocols/lastbook/blob/main/README.md)
- [Upstream MIT license](https://github.com/Immortal-Protocols/lastbook/blob/main/LICENSE)
- [Third-party notices](https://github.com/Immortal-Protocols/lastbook/blob/main/THIRD_PARTY_NOTICES.md)
- [OSM / Geofabrik Europe](https://download.geofabrik.de/europe.html)
- [MapLibre GL JS](https://maplibre.org/maplibre-gl-js/docs/)
