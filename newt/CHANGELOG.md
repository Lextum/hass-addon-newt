# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [3.0.1] - 2026-12-29
### Changed
- Pangolin CLI bumped to 0.25.0.

## [3.0.0] - 2026-12-13
### Changed
- **Breaking:** the add-on now uses the host network (`host_network: true`). Newt advertises Home Assistant's real LAN address, so Pangolin clients on your home network connect directly over the LAN instead of going through the Pangolin server.

### Migration
- In Home Assistant's `configuration.yaml`, replace the `172.30.33.0/24` entry in `http.trusted_proxies` with `127.0.0.1` and `::1`, then restart Home Assistant. Otherwise proxied requests are rejected with HTTP 400.
- In Pangolin, change Home Assistant targets from `homeassistant.local.hass.io:8123` to `127.0.0.1:8123`.
- Targets pointing at other add-ons by hostname (e.g. `a0d7b954-tailscale`) may need to use `127.0.0.1` and the add-on's host port instead.

## [2.0.0] - 2026-12-13
### Changed
- Renamed the add-on to "Pangolin Site Tunnel" (slug and settings unchanged).
- The add-on now runs the official [Pangolin CLI](https://github.com/fosrl/cli) (`pangolin up site`) instead of the standalone Newt binary, which is being phased out upstream. Newt is embedded in the CLI and all existing options keep working unchanged.
- The add-on now has its own version number instead of mirroring Newt's. Each new Pangolin CLI release bumps the patch version, and every changelog entry names the bundled CLI version.
- Bundles Pangolin CLI 0.24.3 (embedded Newt 1.22.2).

## [1.22.2] - 2026-12-11
### Changed
- Newt version bumped to 1.22.2.

## [1.22.1] - 2026-12-09
### Changed
- Newt version bumped to 1.22.1.

## [1.22.0] - 2026-12-08
### Changed
- Newt version bumped to 1.22.0.

## [1.21.0] - 2026-12-04
### Changed
- Newt version bumped to 1.21.0.

## [1.20.1] - 2026-11-20
### Changed
- Newt version bumped to 1.20.1.

## [1.20.0] - 2026-11-04
### Changed
- Newt version bumped to 1.20.0.

## [1.19.0] - 2026-10-21
### Changed
- Newt version bumped to 1.19.0.

## [1.18.1] - 2026-10-03
### Changed
- Newt version bumped to 1.18.1.

## [1.18.0] - 2026-09-30
### Changed
- Newt version bumped to 1.18.0.

## [1.17.0] - 2026-09-16
### Changed
- Newt version bumped to 1.17.0.

## [1.17.0] - 2026-09-16
### Changed
- Newt version bumped to 1.17.0.

## [1.12.3] - 2026-04-30
### Changed
- Newt version bumped to 1.12.3

## [1.9.0-1.2 - 2026-01-29]
### Fixed
- Reverted yesterday / today's commits and bumped version to 1.9.0 and made the addon track Newt version.

## [07.0 - 2025-12-13

### Changed
- Newt version bumped to 1.7.0 (thanks @phil-lipp), necessary for support on new versions of Pangolin.

## [0.6.3] - 2025-11-28

### Documentation
- Explain requirement to disable "Protection mode" when using Docker socket support.

## [0.6.2] - 2025-11-28

### Added
- Implement work by [adriaanConijn](https://github.com/adriaanConijn/hass-addon-newt) to include mTLS, DNS, and Log Level support.
- Implement Docker socket support.

### Changed
- Newt version bumped to 1.6.0.

## [0.5.0] - 2025-06-20

### Changed
- Newt version bumped to 1.2.1.

## [0.4.0] - 2025-05-22

### Changed
- Newt version bumped to 1.1.3.

## [0.3.0] - 2025-03-07

### Changed
- Newt version bumped to 1.0.0.

### Added
- armv7 support has been added, allowing for 32-bit ARM devices.

## [0.2.4] - 2025-02-23

### Fixed
- ARM64 (aarch64) version is now detected properly and downloads the correct binary.

## [0.2.3] - 2025-02-21
This release is purely administrative only. There are no changes to functionality and simply to get the GitHub releases up to speed with everything else. Apologies for the update spam!

### Fixed
- GitHub Action workflow now points to the correct repo. Oops!

## [0.2.2] - 2025-02-21

### Added
- Pre-built images are now built by the GitHub Actions pipeline.

## [0.2.1] - 2025-02-21

### Fixed
- DOCS.md URL in README.md has been fixed.
- README.md updated to clarify that this project builds on the back of the hard work of the team at Fossorial and is not endorsed by them.

### Added
- Pre-built containers are now included in the GitHub Container Repository to save users compiling it on their systems.

## [0.2.0] - 2025-02-08

### Added
- All files for initial release, including logo, DOCS, etc. This is the initial commit.
