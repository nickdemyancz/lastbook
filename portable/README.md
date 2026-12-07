# Lastbook Portable — USB Setup

**Status:** The launcher template is available, but a portable Windows build has not yet been produced or tested. `Start-Lastbook.cmd` is a launcher, not the Lastbook application itself.

## Proposed USB directory layout

```text
LASTBOOK/
  Start-Lastbook.cmd
  App/
    Lastbook.exe
    _internal/             # PyInstaller onedir dependencies (after building)
  LastbookData/
    library-data/
      catalog.json
    derived/              # indexes and caches
    models/               # optional GGUF model (future setup)
```

1. Keep the existing library in `F:\LASTBOOK\LastbookData` (the drive letter is an example and may change). **Do not move or modify the library during initial testing.**
2. After building on Windows, copy the **contents** of `dist/Lastbook/` into `LASTBOOK/App/`, so that `App/Lastbook.exe` exists.
3. Copy [`Start-Lastbook.cmd`](Start-Lastbook.cmd) from this repository directory to the root of `LASTBOOK/`.
4. Run `Start-Lastbook.cmd`. It checks the library catalog and passes the data directory to `Lastbook.exe` using `--data`. The USB drive letter is resolved from the location of the `.cmd` file.

## Before building: upstream source smoke test

Follow the official [run-from-source instructions](../README.md#run-from-source). Running from source on Windows requires Python, the dependencies listed in `packaging/requirements_app.txt`, and the Microsoft WebView2 DLLs from the NuGet package specified in the upstream README.

After preparing the environment, run this command from the repository root:

```powershell
.\.venv\Scripts\python.exe app\main.py --data "F:\LASTBOOK\LastbookData"
```

Replace `F:` with the actual USB drive letter as necessary. Unlike the planned portable build, running from source still requires a prepared Python environment.

## Data safety

- Do not commit library files, third-party licensed materials, GGUF weights, offline maps, or personal data to Git.
- Before experiments that write to `LastbookData`, back up at least important user metadata and indexes.
- Do not assume that Microsoft Edge WebView2 Runtime is available on every Windows computer. Verify and document system dependencies.
- Once a working build is available, test the portable launcher using a USB drive with a different drive letter.

## Project documentation

See the [development roadmap](../docs/PORTABLE-ROADMAP.md) for milestones, requirements, and outstanding work.
