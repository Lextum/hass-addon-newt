# Pangolin Site Tunnel - a Home Assistant add-on for Pangolin reverse-proxy tunnels

The [Fossorial system - with Pangolin](https://docs.fossorial.io/) at its core - is a self-hosted tunneled reverse proxy with identity and access management, designed to securely expose private resources through encrypted WireGuard tunnels running in user space. Think self hosted Cloudflare tunnels.

**This is a community-led repackaging of the Pangolin site client (Newt) as a Home Assistant add-on and is not endorsed by the wider Fossorial / Pangolin project.**

Newt is the site connector that links Pangolin to the services on the same network. Upstream is phasing out the standalone Newt binary in favor of the [Pangolin CLI](https://github.com/fosrl/cli), which has Newt built in, so this add-on runs `pangolin up site`. Install this and connect to your Pangolin instance to allow remote access to Home Assistant, over secure WireGuard tunnels!

[![Add this addon to Home Assistant](https://my.home-assistant.io/badges/supervisor_add_addon_repository.svg)](https://my.home-assistant.io/redirect/supervisor_add_addon_repository/?repository_url=https%3A%2F%2Fgithub.com%2FLextum%2Fhass-addon-newt)

This is a Home Assistant add-on that downloads the official Pangolin CLI binary and runs it on your Home Assistant instance. It exposes the ID, Secret, and Endpoint URL as configuration options within Home Assistant for easy deployment. Visit [the docs](https://github.com/Lextum/hass-addon-newt/blob/main/newt/DOCS.md) to learn how to install it.

## Versioning

The add-on uses its own version number, `X.Y.Z`, independent of the Pangolin CLI version:

- **X** - breaking changes to the add-on itself (e.g. a renamed or removed option that requires reconfiguring).
- **Y** - non-breaking add-on changes (e.g. a new option or feature).
- **Z** - a new Pangolin CLI release, bumped automatically, plus small add-on fixes.

Bumping X or Y resets Z to 0. Every [changelog](https://github.com/Lextum/hass-addon-newt/blob/main/newt/CHANGELOG.md) entry and GitHub release names the bundled Pangolin CLI version.

_This add-on is a fork of the original work by [alexmoras](https://github.com/alexmoras/hass-addon-newt), maintained here to track upstream Pangolin CLI releases automatically. The code for DNS, mTLS, and Log Level is taken from the work done by [adriaanConijn](https://github.com/adriaanConijn/hass-addon-newt)._

_This fork is maintained with the assistance of AI coding tools. The add-on itself contains no AI and runs the official, unmodified Pangolin CLI binary — see [AI_USAGE.md](https://github.com/Lextum/hass-addon-newt/blob/main/AI_USAGE.md)._