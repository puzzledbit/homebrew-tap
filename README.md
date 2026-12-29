# Raccoon Homebrew tap

Install the CLI, terminal UI and browser dashboard from pinned release source:

```sh
brew tap puzzledbit/tap
brew install puzzledbit/tap/raccoon
raccoon --version
```

The tap launches with Raccoon v0.3.0 and requires its published source archive.
Homebrew installs Rust as a build dependency. The formula includes the browser UI
and omits experimental on-device Apple AI; no macOS 26 SDK or Apple account is
required. Run `raccoon` for the terminal UI or `raccoon web` for the browser UI.

Before announcing a platform, verify a source build and formula tests there:

```sh
brew install --build-from-source puzzledbit/tap/raccoon
brew test puzzledbit/tap/raccoon
```

Release details and runtime limitations are documented in
[Raccoon](https://github.com/puzzledbit/raccoon/releases).
The formula is generated from a versioned source archive and SHA-256 sidecar by
`scripts/generate-homebrew-formula.py` in the Raccoon repository. Source archives
and formula checksums must be regenerated whenever the release commit changes.
Verification runs locally, without GitHub CI. No update or cleanup runs
automatically when the formula is installed.

Licensed under MIT OR Apache-2.0; see the included license files.
