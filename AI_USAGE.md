# AI Usage

This repository is a community-maintained fork, and AI coding tools are used in its
upkeep. This document states plainly where that applies, so you can judge the code on
an informed basis.

## What is automated

Tracking new [Pangolin CLI](https://github.com/fosrl/cli) releases is fully automated and
involves no AI at all. The [`Update Pangolin CLI`](.github/workflows/update-pangolin-cli.yml)
workflow runs daily and, when `fosrl/cli` publishes a new release:

1. Verifies the expected Linux binaries are actually attached to the upstream release.
2. Updates `PANGOLIN_CLI_VERSION` in `newt/Dockerfile`, bumps the patch of `version:` in
   `newt/config.yaml`, and prepends an entry to `newt/CHANGELOG.md`.
3. Builds and pushes the add-on images, and only then creates the GitHub release.

These are deterministic text substitutions performed by a shell and Python script. No
model is invoked, and nothing is generated at build or run time.

## Where AI is used

Changes to the add-on itself — workflows, the Dockerfile, `run.sh`, documentation — are
written with AI assistance and reviewed by a human before being merged and released.

## What is not affected

- **The Pangolin CLI binary is never modified.** The add-on downloads official, unmodified
  release artifacts from [`fosrl/cli`](https://github.com/fosrl/cli/releases) and runs
  them as-is. Nothing in this repository patches, rebuilds, or repackages that binary.
- **No AI runs on your Home Assistant instance.** The add-on contains no model, no
  inference, and makes no calls to any AI service. It is a wrapper around the Pangolin
  CLI (`pangolin up site`, which embeds Newt) and nothing more.
- **Your data is not sent anywhere.** Your tunnel configuration, credentials, and
  traffic are handled solely by the Pangolin CLI, exactly as upstream ships it.

## Reporting problems

AI-assisted code can carry mistakes that review does not catch. If you find a bug or
anything that looks wrong, please
[open an issue](https://github.com/Lextum/hass-addon-newt/issues) — reports are welcome
and taken seriously.
