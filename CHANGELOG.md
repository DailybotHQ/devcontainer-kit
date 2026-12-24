# Changelog

All notable changes to devcontainer-kit are documented here. The format is based on
[Keep a Changelog](https://keepachangelog.com/en/1.1.0/), and the project follows
[Semantic Versioning](https://semver.org/): since 1.0.0 a breaking change to the public
interface bumps the major version and the interface number (in 0.x it bumped the minor).

## [Unreleased]

## [1.6.0] — 2026-12-24

Interface stays **2**. Minor: the editor in the image is DeepWorkPlan Vim 2.0.1, a new
editor with no plugins, and the agents layer installs coding-agents-kit v1.8.0, which
can generate images and audio. dck's own commands and `dck.toml` are unchanged.

### Upgrading

- **The editor's keys and settings change** the next time you run `dck init` and
  `dck rebuild`. Version 2 does not have version 1's plugins, plan browser, lanes view
  or Markdown preview. To keep no editor at all, set `editor = false` under `[layers]`.

### Changed

- **DeepWorkPlan Vim v2.0.1** (`DWP_VIM_TAG`, from v1.1.4; tag commit `5a50117f`,
  installer sha256 `b4343d15…` from the release's `SHA256SUMS` and
  `install.sh.sha256`): written from scratch, under the MIT license. The install is one
  clone at the release tag; `--strict` now fails the build when the installed editor
  does not pass its own self-check. The build retries only a failed clone, and no
  longer needs a build-only `pnpm`.

- **coding-agents-kit v1.8.0** (`AGENTKIT_TAG`, from v1.7.1; tag commit `4e7b6cc3`,
  release `SHA256SUMS` sha256 `9bdced6b…`, tarball sha256 `23785c3b…`): `ak image`,
  `ak audio` and `ak media` generate files with a Codex account logged in with ChatGPT,
  and `ak run --resume` sends another turn to a headless session. Audio also needs the
  Sound plugin in that profile. Formats other than PNG and WAV need `ffmpeg`, which the
  image does not install. Its interface stays 1.

- **herdr-peers v2.6.0** (`HERDR_PEERS_TAG`, from v2.4.3; tag commit `3f8d0b81`,
  release `SHA256SUMS` sha256 `d743cc6e…`, 41 skill files): a guide for asking a peer
  for images or audio, native Windows support, and an autopilot that no longer answers
  the brain of another machine's autopilot. When more than one machine runs an
  autopilot, each needs v2.5.1 or later. Protocol stays 2.

## [1.5.3] — 2026-12-17

Interface stays **2**. Patch: the pinned inputs follow the ecosystem round —
coding-agents-kit v1.7.1 and herdr-peers v2.4.3 — and the repository dogfoods
DeepWorkPlan 8.1.7 and AI Diff Reviewer v3.4.5. dck's own surface, Herdr 0.9.5,
DeepWorkPlan Vim v1.1.4 and the Dailybot CLI pin are unchanged.

### Changed

- **coding-agents-kit v1.7.1** (`AGENTKIT_TAG`, from v1.6.2; tag commit `a0dbf641`,
  release `SHA256SUMS` sha256 `62a1083f…`, tarball sha256 `004a27b4…`): v1.7.0 adds
  Omarchy support, Qwen Code and kinds for a local model server (LM Studio, Ollama,
  llama.cpp, vLLM); v1.7.1 raises those kinds' default output limit to 8192 tokens.
  Its interface stays 1 and the agents layer installs it as before; dck does not
  expose the new `qwen` or `*-local` kinds yet.

- **herdr-peers v2.4.3** (`HERDR_PEERS_TAG`, from v2.4.2; tag commit `a24e2016`,
  release `SHA256SUMS` sha256 `b083f0fc…`, 37 skill files): the autopilot's prompts
  no longer claim an approval they do not hold. Protocol and wire formats unchanged.

- **Vendored pack:** DeepWorkPlan **8.1.7** (tag commit `c4e92eb`, `SHA256SUMS` sha256
  `9f27367e…`, all 194 files byte-identical, none extra or missing), from 8.1.5: a v8
  plan is never reported done while its Final Review is owed, and gate evidence is
  bound to the declared check. Repository tooling only.

- **Vendored AI Diff Reviewer v3.4.5** (from v3.4.4; tag commit `60935be`, release
  `SHA256SUMS` sha256 `a3b50556…`, the installed skill byte-identical to the verified
  release tarball). `skills-lock.json`, the addon registry and `AGENTS.md`
  re-stamped. Repository tooling only.

## [1.5.2] — 2026-12-06

Interface stays **2**. Patch: every pinned input moves to the latest release of the
ecosystem round — coding-agents-kit v1.6.2, DeepWorkPlan Vim v1.1.4 and the Dailybot
CLI 3.31.4 — and the repository dogfoods DeepWorkPlan 8.1.5 and AI Diff Reviewer
v3.4.4. None of them changes what a container does: herdr-peers v2.4.2, Herdr 0.9.5
and dck's own surface are unchanged.

### Changed

- **coding-agents-kit v1.6.2** (`AGENTKIT_TAG`, from v1.6.1; tag commit `733603fc`,
  release `SHA256SUMS` sha256 `c0047854…`, tarball sha256 `b3610764…`): no runtime
  change, `ak` behaves as in 1.6.1 and its interface stays 1.

- **DeepWorkPlan Vim v1.1.4** (`DWP_VIM_TAG`, from v1.1.2; tag commit `6bc9f330`,
  installer sha256 `8cbcc85b…` from the release's `SHA256SUMS` and
  `install.sh.sha256`): no editor surface change in v1.1.3 or v1.1.4.

- **Dailybot CLI 3.31.4** (`DAILYBOT_CLI_VERSION`, from 3.31.2): the wheel's URL and
  SHA-256 (`18b2673d…`) are PyPI's for the release. The floors the Dailybot agent
  skill states (v3.25.6: `messenger` needs 3.31.0 or newer) were already met.

- **Vendored pack:** DeepWorkPlan **8.1.5** (tag commit `ebda4d8`, `SHA256SUMS` sha256
  `f7c4795d…`, all 194 files byte-identical, none extra or missing), from 8.1.4. The
  nine command delegators match their templates. Repository tooling only.

- **Vendored AI Diff Reviewer v3.4.4** (from v3.4.2; tag commit `cd10303`, release
  `SHA256SUMS` sha256 `80419fec…`, the bundle checked against it and the 10 installed
  files byte-identical to the bundle). `skills-lock.json`, the addon registry and
  `AGENTS.md` re-stamped. Repository tooling only.

## [1.5.1] — 2026-12-06

Interface stays **2**. Patch: the dailybot layer moves to the Dailybot CLI 3.31.2 and
the image bakes herdr-peers v2.4.2; the repository dogfoods DeepWorkPlan 8.1.4 and AI
Diff Reviewer v3.4.2. coding-agents-kit v1.6.1, DeepWorkPlan Vim v1.1.2, Herdr 0.9.5
and dck's own surface are unchanged.

### Changed

- **Dailybot CLI 3.31.2** (`DAILYBOT_CLI_VERSION`, from 3.29.6): the wheel's URL and
  SHA-256 (`4ecb490c…`) are PyPI's for the release, and the downloaded wheel was
  re-hashed against them. The Dailybot agent skill v3.25.2 needs CLI 3.31.0 or newer
  for its `messenger` sub-skill and 3.30.0 or newer for `kudos --send-as-user`; a
  container with the dailybot layer now meets both after `dck init` and `dck rebuild`.

- **herdr-peers v2.4.2** (`HERDR_PEERS_TAG`, from v2.4.1; peeled tag commit
  `5d817614`, `SHA256SUMS` sha256 `0e7962f5…`, all 50 entries verified file by file
  against the tag's source, 37 skill files): the shipped skill and helper behave as
  in v2.4.0; protocol stays 2.

- **Vendored pack:** DeepWorkPlan **8.1.4** (tag commit `7543afb`, `SHA256SUMS` sha256
  `566f69c5…`, all 194 files byte-identical, none extra or missing), from 8.1.2. The
  nine command delegators match their templates. Repository tooling only.

- **Vendored AI Diff Reviewer v3.4.2** (from v3.4.1; tag commit `4641383`, release
  `SHA256SUMS` sha256 `3b79dce0…`, the bundle checked against it and the 10 installed
  files byte-identical to the bundle): contributor tooling only upstream.
  `skills-lock.json`, the addon registry and `AGENTS.md` re-stamped. Repository
  tooling only.

## [1.5.0] — 2026-12-06

Interface stays **2**. Minor: the image bakes new, backwards-compatible upstream
functionality — herdr-peers v2.4.1 and, in the agents layer, coding-agents-kit
v1.6.1 — together with DeepWorkPlan Vim v1.1.2 and the Dailybot CLI 3.29.6; the
repository dogfoods DeepWorkPlan 8.1.2 and AI Diff Reviewer v3.4.1. Herdr 0.9.5 and
dck's own surface are unchanged. Upgrade with `dck init` and `dck rebuild` so the
image carries the new pins.

### Changed

- **herdr-peers v2.4.1** (`HERDR_PEERS_TAG`, from v2.2.1; peeled tag commit
  `e19acfbc`, `SHA256SUMS` sha256 `efc322c7…`, all 50 entries verified file by file
  against the tag's source, 37 skill files): protocol stays 2, additive since
  v2.2.1 — per-agent account/usage in `plans-v1`/`fleet-v1` (from `ak ps`),
  `pending[]` plans, autopilot `--handoff` and `--adopt`, and new `plan-event-v1`
  events (all from v2.4.0; v2.4.1 ships the same skill and helper behavior).

- **coding-agents-kit v1.6.1** (`AGENTKIT_TAG`, from v1.5.1; tag commit `079b40d`,
  `SHA256SUMS` sha256 `d3dc0c9a…`, tarball sha256 `2356870c…`, re-hashed after
  download): native orchestration and a model policy, from v1.6.0 — `ak ps`
  (sessions-v1 with thresholds, herdr_server and leases), a declared pool (`--only`,
  `AGENTKIT_POOL`), model policy with `--class`, `ak run --pick` / `--failover`, and
  `ak fanout` (fanout-v1). `ak` interface stays 1; every change is additive and
  nothing changes without `models.toml`. v1.6.1 changes no runtime behavior.

- **DeepWorkPlan Vim v1.1.2** (`DWP_VIM_TAG`, from v1.1.0; tag commit `7583bed9`,
  installer sha256 `bf67f7a5…`, re-hashed after download and equal to the release's
  `install.sh.sha256` and `SHA256SUMS`): the editor's vendored pack moves to 8.1.0
  and its harness to herdr-peers v2.4.0; the editor's own surface is unchanged. The
  image installs from the versioned release asset.

- **Dailybot CLI 3.29.6** (`DAILYBOT_CLI_VERSION`, from 3.29.2): the wheel's URL and
  SHA-256 (`66246451…`) are PyPI's for the release, and the downloaded wheel was
  re-hashed against them.

- **Vendored AI Diff Reviewer v3.4.1** (from v3.3.16; tag commit `db17982`, release
  `SHA256SUMS` sha256 `2818d18b…`, the bundle checked against it and the 10 installed
  files byte-identical to the bundle). v3.4.0 adds a turn budget in the findings
  directive for CLI runners with a native cap, and one retry with a raised cap after a
  tier-derived turn-cap stop; v3.4.1 changes contributor tooling only. `skills-lock.json`,
  the addon registry and `AGENTS.md` re-stamped; the `.review/extension.md` overrides
  carry over unchanged. Repository tooling only.

- **Vendored pack:** DeepWorkPlan **8.1.2** (tag commit `4cce02b`, `SHA256SUMS` sha256
  `52478339…`, all 194 files byte-identical, none extra or missing), from 8.0.5:
  host loops (`guide/loops.md`, the next-action step `shared/next_action.py`, the
  headless driver `shared/loop.sh`) and the read surface `shared/plan_status.py`
  from 8.1.0, 8.1.1's fixes for unattended loops, and 8.1.2's Dailybot agent-skill
  v3.25.2 descriptor. The nine command delegators match their templates. Repository
  tooling only.

## [1.4.4] — 2026-11-19

Interface stays **2**. Patch: the agents layer moves to coding-agents-kit v1.5.1 and
the dailybot layer to the Dailybot CLI 3.29.2. Herdr 0.9.5, herdr-peers v2.2.1 and
DeepWorkPlan Vim v1.1.0 are unchanged.

### Changed

- **coding-agents-kit v1.5.1** (`AGENTKIT_TAG`, from v1.5.0; tag commit `1f31c11`,
  `SHA256SUMS` sha256 `fb4c71ed…`, tarball sha256 `8bc7868f…`): `ak install` and `ak
  update` install npm CLIs with their optional packages, so Codex's platform binary
  is no longer dropped, and an installed CLI that does not start is reinstalled once
  and then reported. `ak` interface stays 1.

- **Dailybot CLI 3.29.2** (`DAILYBOT_CLI_VERSION`, from 3.27.0): the wheel's URL and
  SHA-256 (`58fd3aab…`) are PyPI's for the release, and the downloaded wheel was
  re-hashed against them. Repositories that patched the vendored `DAILYBOT_CLI_*`
  lines by hand can drop the patch after `dck init`.

## [1.4.3] — 2026-11-17

Interface stays **2**. Patch: the image moves to Herdr 0.9.5 and herdr-peers v2.2.1.
coding-agents-kit v1.5.0 and DeepWorkPlan Vim v1.1.0 are unchanged.

### Changed

- **Herdr 0.9.5** (`HERDR_VERSION`, from 0.9.3): the binaries now come from
  `herdrdev/herdr`, where the project moved (the old URL only redirected), checked
  against the vendor's release digests. 0.9.4 keeps the server running when the shell
  that started it closes and stops polling forwarded SSH agents every second; 0.9.5 is
  its hotfix.
- **herdr-peers v2.2.1** (`HERDR_PEERS_TAG`, from v2.2.0; tag commit `6b9f17d`,
  `SHA256SUMS` sha256 `9855c625…`, 37 skill files): `autopilot --revive` refuses to
  start without `ak` 1.3.0 or newer instead of spending each plan's retries on launches
  that fail. Protocol stays 2.

## [1.4.2] — 2026-11-17

Interface stays **2**. Patch: Node moves to the 24.22.3 security release, and
herdr-peers' state survives rebuilds. herdr-peers v2.2.0, coding-agents-kit v1.5.0 and
DeepWorkPlan Vim v1.1.0 are unchanged.

### Fixed

- **Node 24.22.3** (`BASE_NODE`, `NODE_VERSION`): 1.4.1 pinned 24.21.0, older than the
  24.22.x security line, so `dck init` downgraded repositories that had pinned 24.22.1 or
  24.22.3. The node-24 base is `node:24.22.3-trixie-slim` (index digest `af02d57b…`,
  read from Docker Hub; its config sets `NODE_VERSION=24.22.3`), and the agents layer's
  Node tarballs are checked against nodejs.org's `SHASUMS256.txt` for 24.22.3. A test
  keeps both on the same release, at or above 24.22.3.
- **herdr-peers' state survives rebuilds:** `dck_start` keeps `~/.local/state/herdr-peers`
  (the delegation log, lead records, replies, autopilot state) on the state volume
  through the new `dck_persist_private_dir`. The volume copy is 0700 and the files
  keep their modes. A non-empty directory already in the container moves onto an empty
  volume; when the volume already has data, the container's copy is moved beside it as
  `<key>.container-<UTC stamp>`, never deleted or shadowed. Repositories that persisted
  it from `docker/local/dev-setup-hook.sh` (`dck_persist state
  "$HOME/.local/state/herdr-peers" dir`) can drop that line: it uses the same volume
  copy ([herdr.md](docs/herdr.md)).

## [1.4.1] — 2026-11-17

Interface stays **2**. Patch: the image bakes herdr-peers v2.2.0 and the repository
dogfoods DeepWorkPlan 8.0.2; coding-agents-kit v1.5.0, DeepWorkPlan Vim v1.1.0 and
dck's own surface are unchanged.

### Changed

- **Pins:** herdr-peers **v2.2.0** (`HERDR_PEERS_TAG`; peeled tag commit `fc19e77`,
  `SHA256SUMS` sha256 `694766b8…`, verified from the release asset; 50 entries, the
  same 37 skill files). Protocol stays 2. 2.2.0 adds the opt-in `autopilot --loop
  --revive` (one fresh agent for a plan whose lead and successors are gone, under a
  one-time ticket and launch caps) and keeps a sanitized copy of unknown screens as
  new fixtures. dck never starts the daemon. The host fallback hint pins the tree
  URL of the new tag.
- **Vendored pack:** DeepWorkPlan **8.0.2** (tag commit `4d3e2f6`, `SHA256SUMS`
  sha256 `332e8f9a…`, all 188 files byte-identical); its descriptors pin
  herdr-peers v2.2.0. The DWP standard stays 8.0.0.

## [1.4.0] — 2026-11-16

Interface stays **2**. Minor: the image bakes herdr-peers v2.1.0 (protocol 2),
coding-agents-kit v1.5.0 and DeepWorkPlan Vim v1.1.0, and the repository dogfoods
DeepWorkPlan 8.0.1; dck's own surface is unchanged.

### Changed

- **Pins:** herdr-peers **v2.1.0** (`HERDR_PEERS_TAG`; peeled tag commit `49e6ab2`,
  `SHA256SUMS` sha256 `02837b81…`, verified from the release asset; 37 skill files,
  one more than v1.3.1). Protocol 2: 2.0.0 adds lead appointment on the human's
  explicit word, the opt-in fail-closed autopilot brain and the plan queue; asks,
  notices and replies stay compatible with 1.x peers. The 2.0.x patches record why
  a brain was retired, default the brain to Claude only and accept coding-agents-kit
  1.5.0's trailing `--ask`. 2.1.0 adds the `fleet ui` views (Attention, Active,
  Waiting, Done, All), denies a permission the daemon cannot accept instead of
  leaving the agent waiting (an agent's own question still waits for the human),
  and reads pack 8.0.0's blocker classes. dck never starts the daemon. The host
  fallback hint (`dck agents` / `dck ask` without herdr-peers) pins the tree URL of
  the new tag.
- **Pins:** coding-agents-kit **v1.5.0** (`AGENTKIT_TAG`; tag commit `c2158fc`,
  tarball sha256 `6a128e70…`, release `SHA256SUMS` sha256 `d8057636…`, verified from
  the release assets). ak interface stays 1. 1.5.0 forces each CLI's own ask mode under
  `AGENTKIT_PERMISSIONS=ask` / `--ask` (an account whose settings default to an
  autonomous mode no longer starts autonomous), ends an ask-mode pick-v2
  `launch.argv` with `--ask` (herdr-peers 2.0.2 and later accept it, which is why both pins
  move together), and adds reported token counts to `ak run --json` (`null` when the
  CLI does not report a field, never imputed). The layer still spells no autonomy
  flag.
- **Pins:** DeepWorkPlan Vim **v1.1.0** (`DWP_VIM_TAG`; peeled tag commit `20dcf80`,
  `install.sh` sha256 `a3303af1…`, release `SHA256SUMS` sha256 `b6942c21…`, all four
  assets verified against it). Same Neovim (0.12.5). 1.1.0 renders the pack 8.0
  surfaces read-only: the plan queue, structured-blocker badges (class C1–C7 and
  resolver) and the v8 contract's autonomy posture; a v7 plan renders as before.
- **Vendored pack:** the `deepworkplan` skill is refreshed from v7.12.1 to **v8.0.1**
  (`skills-lock.json` and `.agents/skills/deepworkplan/`; tag commit `82bc1fd`,
  release `SHA256SUMS` sha256 `0a49c301…`, all 188 files verified against it, no
  extra or missing file). 8.0 carries DWP standard 8.0.0: new plans write
  plan-contract/v8 (v7, v6 and v5 plans keep their generation), and the v8 schemas
  (plan-contract, journal-event, plan-snapshot) are frozen; 8.0.1 moves the pack's
  vim pin to v1.1.0. Its addon descriptors pin herdr-peers v2.1.0,
  coding-agents-kit v1.5.0 and DeepWorkPlan Vim v1.1.0, matching the image.
  `AGENTS.md` now declares `DWP standard: 8.0.0`; delegators unchanged (9/9 routes
  intact); repo conformance re-run: CONFORMANT (17 passed, 0 advisory).

## [1.3.0] — 2026-11-15

Interface stays **2**. Minor: the new opt-in `[compose] container_only` key renders
container-only named volumes for workspace subpaths; the default render is unchanged.

### Added

- **`[compose] container_only`** (opt-in): workspace subpaths mounted as project-scoped
  named volumes (`co-<path-slug>`, e.g. `co-app-node_modules` over `/app/node_modules`),
  read-write, on the main service — so what the container builds there never reaches the
  host's checkout. The case it exists for: the workspace is a bind mount and an
  in-container `npm`/`pnpm` install on a macOS or Windows host purges `node_modules`
  for its own platform, destroying the host's install. The entrypoint gives each mount
  point to the configured user at every container start (a no-op once it is the user's,
  `DCK_CONTAINER_ONLY`); a path the user block also mounts, and a derived volume name
  already used by `compose.state_volume` or `[compose] volumes`, are refused (one mount
  per path).
  (`dck-config-v2.json` gained the key.)

## [1.2.0] — 2026-11-15

Interface stays **2**. Minor: the image bakes new, backwards-compatible upstream
functionality — herdr-peers 1.3.0's loop and coding-agents-kit 1.3.0's pick-v2 —
so semver puts it at 1.2.0; nothing in dck's own surface changes.

### Changed

- **Pins:** herdr-peers **v1.3.1** (`HERDR_PEERS_TAG`; peeled tag commit `b6ffe529`,
  `SHA256SUMS` sha256 `c90bce90…`, verified from the release asset; 36 skill files,
  two more than v1.3.0 — the `fleet-v1` and `plan-event-v1` schemas now ship inside
  the skill). Protocol 1 is unchanged. 1.2.4 added background autopilot; 1.3.0 adds
  `autopilot --loop` — the human-started daemon keeps open plans running to their
  end across machines, with the read-only `plans` and `fleet` verbs, the fleet
  map/UI and `--notify` plan events. 1.3.1 documents the reply-route address alias,
  bounds a pass's notify budget and fixes the installed skill's schema links. dck
  never starts it. The host fallback hint (`dck agents` / `dck ask` without
  herdr-peers) pins the tree URL of the new tag.
- **Pins:** coding-agents-kit **v1.4.0** (`AGENTKIT_TAG`; tag commit `d757d695`,
  tarball sha256 `ec4cdff9…`, release `SHA256SUMS` sha256 `1ae33b64…`, verified from
  the release assets). ak interface stays 1: v1.3.0 adds pick-v2 (`ak pick --kinds`
  with `launch.argv`, `launch.permissions auto|ask` and the `qualifies` form) and
  `--model` as a head flag mapped to each CLI's own flag; v1.4.0 adds `ak update`,
  documented human-invoked only.
- **Vendored pack:** the `deepworkplan` skill is refreshed from v7.9.0 to
  **v7.12.1** (`skills-lock.json` and `.agents/skills/deepworkplan/`; release
  `SHA256SUMS` sha256 `a8b737d9…`, all 182 files verified against it). It carries
  the v7 hardening (#88), the plan registration with the herdr-peers loop and the
  Dailybot notifier (#91) and the notifier hotfix in 7.12.1 (`notify-dailybot.py`
  now accepts `herdr-peers/plan-event-v1`, stdin capped at 64 KiB), and pins
  herdr-peers v1.3.1 and coding-agents-kit v1.4.0 — matching the image. Delegators
  unchanged (9/9 routes intact); repo conformance re-run: CONFORMANT (17 passed,
  0 advisory).

## [1.1.2] — 2026-11-15

Interface stays **2**. Patch: the image bakes the current herdr-peers release;
nothing in dck's own surface changes.

### Changed

- **Pins:** herdr-peers **v1.2.1** (`HERDR_PEERS_TAG`; peeled tag commit `6c493ec`,
  `SHA256SUMS` sha256 `aef2c64c…`, verified from the release asset; 32 skill
  files, two more than v1.1.0: `autopilot.md` and `scripts/autopilot.py`).
  Additive upstream: protocol 1 is unchanged; 1.2 adds `herdr-peers autopilot`,
  an optional daemon only a human starts that accepts the recommended option on
  agents' waiting screens. dck never starts it. The host fallback hint
  (`dck agents` / `dck ask` without herdr-peers) pins the tree URL of the new tag.

## [1.1.1] — 2026-10-25

Interface stays **2**. Patch: the image bakes the current coding-agents-kit and
DeepWorkPlan Vim releases and the vendored reviewer matches the pack's pin;
nothing in dck's own surface changes.

### Changed

- **Pins:** coding-agents-kit **v1.1.0** (`AGENTKIT_TAG`; tag commit `ec6d1c5`,
  tarball sha256 `abfa36d3…`, `SHA256SUMS` sha256 `0de0d54a…`, verified from the
  release assets). Minor upstream, additive: `ak usage` lists measurable blocks
  first; interface 1 unchanged.
- **Pins:** DeepWorkPlan Vim **v1.0.1** (`DWP_VIM_TAG`; peeled tag commit `69a4d84`,
  installer sha256 `24a55023…`, `SHA256SUMS` sha256 `304667a4…`, verified from the
  release assets). Maintenance release.
- **Vendored skill:** ai-diff-reviewer **v3.3.16** — the version the DeepWorkPlan
  pack v7.9.0 pins. Installed through the pinned tree-URL channel; the release
  `SHA256SUMS` sha256 `af29e326…` verified from the asset, the bundle digest
  checked against it, and the installed tree byte-compared against the verified
  bundle. `skills-lock.json`, the addon registry and AGENTS.md re-stamped.

## [1.1.0] — 2026-10-25

Interface stays **2**. Minor: herdr-peers **v1.1.0** inside every container —
native debates (`herdr-peers debate tally|claims|anon|filings|panel`) and
`--wait-blocked` on `reply` / `notify`, additive on protocol 1 — plus the
DeepWorkPlan pack at **v7.9.0** (contributor-side dogfood).

### Changed

- **Dogfood:** DeepWorkPlan pack **v7.9.0** (tag `cf935e3`; `SHA256SUMS` sha256
  `96aba583…`; all 178 pack files verified; the installed tree is byte-identical
  to the tag). The pack pins herdr-peers **v1.1.0** in its herdr addon — the
  same tag this release embeds — and ai-diff-reviewer v3.3.16 (this repo's
  vendored reviewer stays v3.3.14, one patch behind the pack's pin); the
  agentkit v1.0.1, devcontainer v1.0.1 and DeepWorkPlan Vim v1.0.0 pins are
  unchanged. The addon registry records the dev container at **v1.1.0**.
- **Pins:** herdr-peers **v1.1.0** (`HERDR_PEERS_TAG`; tag commit `4f5ae5a`,
  `SHA256SUMS` sha256 `ba37ea34…`). Additive: protocol 1 is unchanged; it adds
  native debates (`herdr-peers debate tally|claims|anon|filings|panel`, with
  templates) and `--wait-blocked` on `reply` / `notify`. The host fallback hint
  (`dck agents` / `dck ask` without herdr-peers) now pins the tree URL of the tag.

## [1.0.1] — 2026-10-13

Interface stays **2**. Patch: coding-agents-kit **v1.0.1** so `@default` stays its own
account inside containers, and a doctor warning when a shared `codex@default` would
mix host and container Codex versions on the same state DB.

### Changed

- **Pins:** coding-agents-kit **v1.0.1** (`AGENTKIT_TAG`; tag commit `3f51881`, tarball
  sha256 `923277aa…`, `SHA256SUMS` sha256 `de17573e…`). `@default` is the container's
  own account: the login profile no longer points `CLAUDE_CONFIG_DIR` / `CODEX_HOME`
  at `[agents] default_profile` (that made `@default` the named profile). A bare
  `ak <cli>` still follows `AGENTKIT_DEFAULT_PROFILE_<CLI>` when that is set.
  `ak usage` lists `@default`, and `ak <cli> @default` — and a plain `claude` /
  `codex` — uses the container's own home. Claude's `@default` is its own
  directory on the claude volume (`~/.claude`).

### Added

- **`dck doctor`:** when `[agents] host_profiles` shares `codex@default` (the host's
  live `~/.codex`, read-write inside), a warning (text and `--json`, schema-additive
  `host_profiles.codex_versions`) if the host's `codex --version` differs from the
  container's. A mismatched pair has corrupted that state DB; use a named profile
  inside (`ak codex @name`) or align the versions.

### Fixed

- **Herdr:** a changed `[herdr] label` renames the machine again. dck ran
  `herdr machine rename --label <label> <id>`, the order Herdr 0.9.3's `--help`
  prints but its parser rejects (`usage: herdr machine rename <profile-id> --label
  <label>`); the failure stopped the rest of `dck up` (the machine id pushed inside,
  the mesh refresh, the layout). dck now passes the id first.
- **Herdr:** `dck herdr add|status|repair` and `dck up` no longer report a stopped
  remote server as answering. `herdr status server` exits 0 and prints
  `status: not running` while no server runs; dck now requires its
  `status: running` line.
- **Herdr:** `dck up` (and `rebuild`, `start`, `restart`) waits for the container's
  Herdr server before creating the standard layout, up to `DCK_HERDR_LAYOUT_WAIT`
  seconds (default 60) and only while the host's Herdr runs; when it does not start
  in time the layout is skipped with a note (run `dck herdr layout`) instead of
  failing with "the Herdr layout could not be created".
- **dev.sh:** the plain-compose fallback (no dck installed) chooses
  `DCK_HOST_SSH_AUTH_SOCK` by Docker provider before `up` and `rebuild`, as dck does:
  `/dev/null` on a provider without Docker Desktop's agent socket (colima, podman, …),
  so the agent bind no longer fails the start there. A bare `docker compose up` on
  such a provider still needs `DCK_HOST_SSH_AUTH_SOCK=/dev/null` (documented in the
  rendered compose file and `docs/config.md`).

## [1.0.0] — 2026-10-13

The first stable release. Interface stays **2**; nothing breaks from v0.3.7, so upgrade with
`dck init` and `dck rebuild` so the image carries the new pins.

### Stability commitment

From 1.0.0 the public interface follows semver: a breaking change to it needs a new major
version (and, for the files below, a new interface number). The public interface is:

- **The `dck` verbs and flags:** `init`, `setup`, `up`, `down`, `stop`, `start`, `restart`,
  `ps`, `logs`, `shell`, `exec`, `build`, `rebuild`, `config`, `ports`, `ssh`, `herdr`,
  `host`, `agents`, `ask`, `doctor`, `--skill`, `help`, `--version`, their documented flags
  (`--repo`, `--profile`, `--project`, `--trust`, `--compose-file`, `--service`, …) and the
  exit codes (0 ok, 1 failed, 2 usage, 3 configuration, 4 environment, 5 refused).
- **The schemas:** `dck.toml` and the host profile (`docs/schema/dck-config-v2.json`,
  `dck-profile-v2.json`) and the `dck doctor --json` report (`dck-doctor-v2.json`).
- **The render contract:** the files `dck init` writes and owns (`devcontainer.json` keys,
  compose, `docker/local/<service>/`, `dev.sh`), the `dck:managed` markers and user blocks it
  preserves, and the environment the entrypoint reads.

Internals (`lib/`, the layer installers, the image's build steps) are not part of it.

### Changed

- **Pins:** herdr-peers **v1.0.0** (`HERDR_PEERS_TAG`, verified by the sha256 of its
  `SHA256SUMS`, `11634ef2…`; tag commit `3bf118d`, 16 files), its first stable release
  (protocol 1).
- **Pins:** coding-agents-kit **v1.0.0** (`AGENTKIT_TAG`; tag commit `57b82fa`, tarball
  sha256 `1fd86b4f…`, `SHA256SUMS` sha256 `8995e737…`), its first stable release; the
  layer's install call (`install.sh --no-rc`) and its three skills are unchanged.
- **Pins:** deepworkplan-vim **v1.0.0** (`DWP_VIM_TAG`; tag commit `f0929f9`, `install.sh`
  sha256 `d1aaa207…`, the value its `SHA256SUMS` and `install.sh.sha256` publish), its first
  stable release: visible selections, OSC 52 copy without a clipboard tool, no stray start
  screen row.

### Fixed

- **A flaky editor layer no longer fails the image build.** The deepworkplan-vim installer
  runs with `--strict`, and one plugin clone that lost a race with the network (seen as
  `missing: nvim-cmp`, or `lualine.nvim` / `nvim-tree.lua` away from the lockfile) failed the
  whole build. `editor.sh` now reruns the installer when `--strict` reports a plugin problem —
  up to 3 attempts, with a growing pause — and then fails the build, loudly; any other
  installer failure (a checksum, a refusal) still fails at once. The `images` scope runs the
  retry against a stub installer: one or two flaky attempts recover, three fail, and a
  non-plugin failure is never retried.
- **Docs:** every user doc, `AGENTS.md`, `SECURITY.md`, `CONTRIBUTING.md` and the dck skill
  re-verified against the code (init's base image and marker refusal, the App layout, doctor's
  problem list, satellites, PRIMARY mode, presets, `dev_sh`, `node_first`, per-developer CLIs);
  the README opens with a theme-aware logo (`assets/`).

## [0.3.7] — 2026-10-13

Interface stays **2**. Upgrade with `dck init` and `dck rebuild` so the image carries the new
herdr-peers.

### Changed

- **Pins:** herdr-peers **v0.3.2** (`HERDR_PEERS_TAG`, verified by the sha256 of its
  `SHA256SUMS`, `8a8112ee…`; tag commit `da167c5`, 16 files): agents inside a container get
  notices, plan lead records (`lead`, `status --pane`, `lead show --pane`) and `DWP_PLAN`
  ids, which DeepWorkPlan 7.7.1 lanes rely on. The image build checks every file its `SHA256SUMS`
  lists (now also `bin/` and `docs/schema/`); the image and dck's host copy
  (`dck host peers install`) still install only the skill, every file of it listed.
- **Pins:** coding-agents-kit **v0.7.1** (`AGENTKIT_TAG`; tag commit `0e3e3c6`, tarball
  sha256 `5a6e5380…`, `SHA256SUMS` sha256 `ccf0919e…`): `ak status`, a named profile's
  suffixed API-key variable counts as its login, Gemini API keys listed under Antigravity,
  and the Antigravity launch warning only where the Google login is machine-wide.
- The repository's own container is re-rendered at v0.3.7, and the `images` scope now fails
  when `docker/local/app/dck/` differs from its sources (`images/versions.env`,
  `images/common/`, `lib/entrypoint.sh`, `lib/layers/`) or from `VERSION`; the `docker` scope
  checks that `herdr-peers --version` inside both fixtures is the pinned tag.

## [0.3.6] — 2026-10-12

Interface stays **2**.

### Added

- **Two modes for the coding-agent CLIs.** The default: the CLIs chosen at onboarding
  (`[agents] clis`) are wired (home volume, `DCK_AGENTS` persistence, host-profile sharing,
  `default_profile`) and installed for everyone; a developer may install fewer. The
  **advanced** opt-in, `[agents] supported = "all" | [...]`, wires every supported CLI,
  installed or not, and each developer chooses what to install; `dck init` offers it
  (one interactive question for a new `dck.toml` with the agents layer, or
  `dck init --supported all|"a b"`). What **your** image installs: env
  `DCK_AGENT_CLIS` > `DCK_AGENT_CLIS` in `docker/local/.env` > host profile `[agents] clis`
  (replace), then `clis_extra` (add) > dck.toml `clis` (`[]` = none), plus every
  `INSTALL_<CLI>_CLI` that is exactly `true` (environment or `docker/local/.env`). An
  unknown or unwired name stops `dck up` / `rebuild` (exit 3) with the list (in the default
  mode, with the way to the advanced mode); the layer refuses it at build time too
  (`DCK_AGENT_SUPPORTED`). See
  [docs/config.md](docs/config.md#each-developers-coding-agent-clis).
- The rendered compose passes `DCK_AGENT_CLIS: "${DCK_AGENT_CLIS:-<clis>}"` and one
  `INSTALL_<CLI>_CLI: "${INSTALL_<CLI>_CLI:-false}"` per wired CLI as build args, so
  plain compose and the editor's rebuild read `docker/local/.env` too; `dck init` creates
  a create-only `docker/local/.env.example` that explains the repository's mode and its
  options.
  `dck up` / `rebuild` pass the effective list, through a fourth runtime overlay
  (`<project>-clis.yml`, the build arg only) when it differs from dck.toml's.
- The image records what it installed (`/opt/dck/agent-clis`): `dck up` warns and `dck
  doctor` reports **rebuild needed: dck rebuild** when it differs from the requested list;
  the doctor shows the mode, supported, requested (with its source) and installed
  (`layers.clis_mode`, `clis_supported`, `clis_effective`, `clis_source`, `clis_image`).
- **PRIMARY mode.** `dck [--project P] --compose-file F… <verb>` without `--service` runs
  the main service through other compose files (a repository's own overlay, for example a
  preview proxy's backend file): the files replace `dockerComposeFile` in order, dck's
  runtime overlays still go last, with the same alias, label and Herdr machine as a plain
  `up` and every host step (always the compose backend). For `up`, `rebuild`, `down`,
  `ps`, `logs`, `shell`, `exec`, `ssh`, `stop`, `start`, `restart`, `config`, `herdr`,
  `doctor` (which lists the files in use: `repo.compose_files`, `compose_override`).
- **`antigravity` as a coding-agent CLI kind** (`[agents] clis`, `supported`, the host
  profile's `clis` / `clis_extra`, `DCK_AGENT_CLIS`, `INSTALL_ANTIGRAVITY_CLI`): the agents
  layer installs the Antigravity CLI (`agy`) through `ak install antigravity`, and the
  entrypoint persists `~/.gemini` on an `antigravity` volume. Inside a container `agy`
  reaches no OS keyring, so it keeps each Google login in a file under that home —
  one login per ak profile (`ak antigravity @name`), several accounts side by side,
  which the macOS Keychain's single slot never allowed. Its profiles stay unshareable
  from the host (`[agents] host_profiles` skips them, as before). A state volume can no
  longer be named `antigravity` (it is the CLI's home volume).

### Changed

- An existing repository keeps its wiring (the default mode: its `clis`); its compose
  file gains the build args, so `dck up` and `dck doctor` report it as stale until
  `dck init` re-renders it.
- `[agents] host_profiles` shares the ak profiles of the wired CLIs that exist on the host
  (in the advanced mode, every supported CLI, installed or not); what it skips is reported
  for the requested CLIs only.
- `--service` needs `--project`; `--compose-file` without `--service` is PRIMARY mode
  (it was a usage error).
- Agent tooling: the vendored `deepworkplan` skill moves to v7.6.3 and the AI Diff Reviewer
  skill to v3.3.11, the pack's pin (`skills-lock.json`, AGENTS.md provenance), through the
  pack's own upgrade flow and addon planner; `.dwp/config.json` now also records the dev
  container addon (the repository's own dck container, v0.3.5).
- **Pins:** coding-agents-kit **v0.7.0** (`AGENTKIT_TAG`; tag commit `d2b5b59`, tarball
  sha256 `8bd2746b…`, `SHA256SUMS` sha256 `c30da1be…`): the `antigravity` kind, `ak usage`
  for Antigravity, and ak's capacity and lease commands.

### Fixed

- With `[agents] host_profiles` on, an ak profile created inside for a CLI the host does not
  share (antigravity, cursor, or a CLI with no host profile) was written to
  `~/.dck/host/agentkit/profiles/<cli>/` in the container layer, so `dck rebuild` (or any
  recreate) lost it and its login. The entrypoint now links that directory to the CLI's
  directory on the `agentkit` volume (0700) — the one ak uses with the option off. Before
  a recreate, `dck up --recreate` and `dck rebuild` run that step inside the old container,
  so an older image's layer-only profiles move onto the volume first, without overwriting
  the volume's copy (the rest is kept on the volume as `.<cli>.dck-pre-volume-<UTC>`,
  logged by path). Shared CLIs' directories (the host's mounts) and anything on another
  device are never moved; a link pointing outside the volume is refused. See
  [docs/layers.md](docs/layers.md#host-accounts).
- The preflight checked devcontainer.json's compose files even when `--compose-file`
  (PRIMARY mode, satellites) replaced them, so a given file with `privileged`, the Docker
  socket, host mounts or a path outside the repository started without `--trust`. It now
  checks the files compose runs.
- `dck up` reused an image dck did not build when one already had the service's tag (a
  pre-dck image left by a repository's old tooling, with its own entrypoint), so no host
  step ran until `dck rebuild`. `dck up` now inspects the image first: one without dck's
  `DCK_IMAGE_VERSION` or `dck-entrypoint`, or built by another dck version than the
  repository's render (`docker/local/<svc>/dck/VERSION`), is rebuilt and its container
  replaced, with a note naming the image and why.
- `dck down` left the primary's Herdr machine registered (only a satellite's `down`
  removed it). It now removes the machine and SSH alias `dck up` registered whenever the
  dev service goes down; the next `dck up` registers them again.

## [0.3.5] — 2026-10-12

Interface stays **2**.

### Added

- **Workspace satellites through dck.** `dck --project P --compose-file F… --service S
  up|down|ps|logs|shell|exec|ssh|…` acts on one service of another compose project — a
  second instance of a dev service (`<svc>satellite`) with its own project, files and
  ports — with every host step the main service gets: the authorized dck key, `[ssh]
  copy_keys`, host-profile overlays and `default_profile`, the git identity,
  `HERDR_PEERS_SELF`, its own Herdr machine (alias `dck-<project>-<service>`, label
  `<project> · <service>` or `--label`) with the mesh, and the Codex/Claude container
  config. Its sshd port is read from compose. `down` removes only that service, its Herdr
  machine and its SSH alias; the main service is never touched.
- `up --seed-state-from VOLUME` (satellites) copies only the login state (`config_gh`,
  `config_dailybot`; never history, keys or Herdr state) from another state volume into
  the satellite's, once, while it is empty.
- A recipe for repositories that start satellites from their own scripts
  ([docs/shared-stack.md](docs/shared-stack.md#workspace-satellites)).

### Fixed

- **A workspace under the renamed user's home builds.** With `user` other than `dev`
  and a workspace inside that user's home (`user = "node"`, `workspace =
  "/home/node/app"`), the base block ran `WORKDIR <workspace>` before renaming the
  uid-1000 user: `WORKDIR` created `/home/node` first and `usermod -m` failed (exit 12).
  The rename and home move now come before `WORKDIR`, and such a workspace is created
  owned by the user. Every flavour; a repository without a renamed user renders as
  before.

## [0.3.4] — 2026-10-12

Interface stays **2**.

### Changed

- **Pins:** coding-agents-kit **v0.5.3** (`AGENTKIT_TAG`; tag commit `5124f93`, tarball
  sha256 `f0903bf6…`, `SHA256SUMS` sha256 `0ab8e810…`): Codex launched with `--no-daemon`
  when the app-server daemon is missing.

- **Panes Herdr restores no longer land on a login screen.** Herdr's session restore
  relaunches a plain `claude --resume <id>` or `codex resume`, without ak. With
  `[agents] default_profile` set (and shared), the container's login profile now exports
  `CLAUDE_CONFIG_DIR` / `CODEX_HOME` as that profile's home, so a plain CLI uses the
  default account; a value already set (ak's own) wins. `dck doctor` shows it.
- **Codex skips its startup update check and the app-server daemon's auto-start inside
  containers.** The entrypoint (`dck_codex_config`) writes `check_for_update_on_startup
  = false` and `[features] daemon_auto_start = false` into the container's own Codex
  configs (`~/.codex` on its volume, ak codex profiles on the container's
  volume) at every start, since dck pins every CLI version. Never in the host's Codex
  home or a host-shared profile; a value the developer set is kept. Codex's hooks are
  not pre-trusted: that consent stays the developer's.
- `dev.sh` surfaces dck's refusals (exit 5: a container configuration that reaches the
  host and needs `--trust`, or markers to fix) on stdout too, so a caller that discards
  stderr still sees why `up`, `build` or `rebuild` stopped.

## [0.3.3] — 2026-10-12

Interface stays **2**. Additive: a repository that sets none of the new keys renders
byte-identically to v0.3.2.

### Added

- **`HERDR_PEERS_SELF` inside containers.** Asks from a Codex pane failed with "no reply
  route" until `HERDR_PEERS_SELF` named the container's machine id in the host's Herdr
  catalog. `dck up`, `dck herdr add` (after every registration) and `dck herdr mesh` now
  record that id on the state volume (new entrypoint function `dck_herdr_self`) and the
  login profile exports it; `dck herdr remove` clears it. `dck doctor` shows both ids
  (`herdr self`; `herdr.id` / `herdr.self_inside` in `--json`) and flags a mismatch.
- **Shared compose stacks** ([docs/shared-stack.md](docs/shared-stack.md)), all additive:
  a repository that sets none of these renders byte-identically to v0.3.2.
  - **The user block**: `# >>> user:<svc> >>>` … `# <<< user:<svc> <<<` inside the dck
    service, kept verbatim. Plain keys for what dck does not render (`depends_on`,
    `healthcheck`, …); `x-dck-merge:` for keys it does, merged at `dck init` (lists
    appended, maps merged with the user's entry winning, scalars and replace-only keys
    such as `command` and `entrypoint` replaced in any YAML form). A plain key dck also
    renders is refused with the fix.
  - **Top-level `user:volumes` / `user:networks` sub-blocks** and `[compose] volumes`, so
    the file's other services (a database, workers) declare their data volumes and
    networks with their exact names and existing volumes keep reattaching; a name
    declared twice is refused.
  - **Port strings**: `ssh_port` and `ports` accept compose expressions
    (`"${DJANGO_RUNSERVER_HOST_PORT:-8000}:8000"`, `"5001:3000"`), loopback-prefixed
    unless they name a host IP; the launcher resolves `${VAR:-default}` (environment,
    then `docker/local/.env`) for `dck ssh`, Herdr and the doctor.
  - `[build] context` (build from the repository root; dck's `COPY` paths follow it) and
    `[build] dockerfile` (a Dockerfile shared by several services, where dck's blocks and
    its `dck/` directory go).
  - `[compose] project` and `[compose] networks` (one top-level `networks:`, external).
  - `[agents] node_first = true`: the agents' own Node first on PATH (Dockerfile
    `ENV` and login shells), for a repository whose tooling needs it; off by default.
  - `dev_sh = false` (`dck init --no-dev-sh`): a repository that keeps its own `dev.sh`;
    `dck init` neither creates nor touches it.
  - `[agents] presets`: the ak alias presets (`classic`, `providers`). Unset keeps both,
    as before; new renders write `presets = []` (off).
- **`[agents] default_profile`** (host profile): `{ claude = "@work3" }` exports
  `AGENTKIT_DEFAULT_PROFILE_<CLI>` into containers when that profile is shared, so a
  bare `ak claude` inside uses that account (coding-agents-kit v0.5.2+); the macOS
  `@default` Claude login lives in the keychain and cannot be shared. `dck doctor` shows
  the mapping and flags a mapping it cannot apply.
- `dck doctor`: Docker Compose >= 2.24 (satellites with `extends` + `!reset`), a compose
  file that does not reflect `dck.toml` or its user block (`dck up` and `dck rebuild`
  warn too), and what the user block overrides (`compose_render` in `--json`).

### Fixed

- **The agents layer no longer replaces the image's Node.** When the image's `node` was
  missing or older than the pinned major, the pinned Node was extracted over
  `/usr/local`, replacing a repository's production Node and mixing npm trees (an
  `ak install codex` could fail silently). It now goes into its own prefix
  (`/opt/dck/node`); `ak install` runs with it first on PATH and the npm-installed agent
  CLIs are launched on it, while the repository's `node` stays the shell's.
- **A rebuilt peer's new host key reaches every container.** `dck herdr mesh` (run from
  any repository) re-reads each running peer's sshd host key from the container itself
  and re-pins it before pushing, so the host's hop and every other container follow a
  peer rebuilt outside its own `dck up`.
- **The host's git identity in every container.** `dck up`, `rebuild`, `start` and
  `restart` push `user.name`, `user.email` and, when the host signs with SSH, the signing
  setup (`key::<public key>`, never a path or a private key) into the container user's
  git config (`dck_git_identity_host`); no `~/.gitconfig` mount and no `DCK_GIT_*` in the
  repository's `.env` needed (a `DCK_GIT_*` value still wins for its key). `dck doctor`
  shows the identity and its source.
- **The Dailybot CLI login survives rebuilds** whether the dailybot layer or the
  repository installed the CLI: `~/.config/dailybot` is always on the state volume.
- `[compose] project` wins over `COMPOSE_PROJECT_NAME` in the environment or the compose
  `.env` (passed with `-p`); `dck doctor` resolves the project the same way.

### Changed

- **Pins:** herdr-peers **v0.2.3** (`HERDR_PEERS_TAG`, verified by the sha256 of its
  `SHA256SUMS`, `dad7faff…`; tag commit `ff7b7aa`): state kept per machine, so a
  checkout bind-mounted into a container no longer shares the host's `self.json`.
- **Pins:** coding-agents-kit **v0.5.2** (`AGENTKIT_TAG`; tag commit `af25837`, tarball
  sha256 `12cbf6e2…`, `SHA256SUMS` sha256 `2bedc980…`): reads
  `AGENTKIT_DEFAULT_PROFILE_<CLI>` (`[agents] default_profile`).
- **Markers are all-or-nothing.** A compose file or Dockerfile with some of dck's markers
  but not all, or with unbalanced markers, is refused with the fix instead of being
  replaced or appended to (a block appended at the end could land inside another
  mapping). A file without any dck marker is still proposed as a whole-file replacement.

## [0.3.2] — 2026-10-11

Interface stays **2**.

### Added

- **The host's SSH keys inside containers, opt-in** (`[ssh] copy_keys = true` in the host
  profile; off by default, a repository's `dck.toml` cannot set it). Tools that only offer
  key files, such as `gh auth login`, ignored the forwarded agent and asked to generate a
  new key. With it on, `dck up` binds the host's `~/.ssh` read-only at `~/.ssh_host`
  through a runtime compose overlay (`$TMPDIR/dck-<uid>/<project>-sshkeys.yml`), and every
  container start copies its `id_*` keys into the container's `~/.ssh` on the state
  volume (private 0600, `.pub` 0644, refreshed when they change on the host, removed when
  removed there). dck's own `config`, `config.d/`, `authorized_keys` and
  `known_hosts.dck-host` are never touched, a key the container made itself is kept, and
  the agent forwarding is unchanged. Turning it off removes the copies at the next start.
  While it is on, the whole host `~/.ssh` is readable inside (read-only), not only the
  `id_*` keys, and private keys rest in the state volume: the trade-off and the wipe are
  in `docs/SECURITY.md`. New entrypoint function `dck_ssh_copy_keys`.
- `dck setup` asks once, on a terminal, whether to copy the host's SSH keys (default no)
  and records the answer in the profile's `[ssh]` table.
- `dck doctor` reports the opt-in and the key file names (`ssh keys copied: …`, names
  only); `doctor --json` gains an optional `ssh_keys` object (`enabled`, `reason`,
  `host_keys`, `copied`).
- The agents layer installs coding-agents-kit's three skills (`agentkit`,
  `agentkit-setup`, `agentkit-orchestrate`) from the same verified release tarball into
  the image's shared skills directory; the entrypoint links them into every agent's
  skills directory at each start, so a recreate no longer loses them.

- The repository dogfoods its own container (`.devcontainer/`, `docker/local/`,
  `dev.sh`): python-3.13 with every coding-agents-kit CLI, Herdr, herdr-peers and
  shellcheck, registered as a Herdr machine; the unit gate runs inside.

### Fixed

- **`[compose] state_volume`** in `dck.toml` (and `dck init --state-volume NAME`): the
  name of the service's state volume (sshd host key, `~/.ssh`, gh auth, Herdr client
  state, history). It was hardcoded as `state`, so repositories sharing one compose
  project (one `COMPOSE_PROJECT_NAME`) all mounted one `<project>_state` volume. The
  default stays `state`, so no existing install loses its volume; only the compose
  volume's name changes, the mount point (`~/.dck/volumes/state`) does not. The agents
  layer's volumes stay shared by name.
- `dck doctor` flags a compose project shared with other services whose state volume is
  not per service (or another service mounting the same state volume), with the fix;
  `doctor --json` gains an optional `compose` object. The doctor now resolves the compose
  project like the launcher and compose (`COMPOSE_PROJECT_NAME` from the environment or
  the compose directory's `.env` before the file's `name:`).
- `dck doctor` says when Claude's default account will not be logged in inside (its
  host login is the macOS keychain, never shared, and `CLAUDE_CODE_OAUTH_TOKEN` is not in
  ak's env file), with both fixes, instead of a bare "not copied" line.
- A container built from scratch reaches the host and its peers at once: `dck rebuild`,
  `dck start` and `dck restart` now run the same post-start steps as `dck up` — the Herdr
  machine is registered (re-added when it was removed, its host key re-pinned), the mesh
  and the host-catalog mirror are pushed, and the layout is created. A rebuild after the
  volumes were removed left an empty Herdr catalog inside until `dck herdr mesh` ran by
  hand.

### Changed

- **Pins:** coding-agents-kit **v0.5.1** (`AGENTKIT_TAG`; tag commit `48c38f8`, tarball
  sha256 `62cde0e8…`, `SHA256SUMS` sha256 `400e8fd6…`).
- Agent tooling: the vendored `deepworkplan` skill moves to v7.6.1 (`skills-lock.json`,
  AGENTS.md provenance), through the pack's own addon planner; the AI Diff Reviewer
  stays at v3.3.9, the pack's pin.

## [0.3.1] — 2026-10-11

Interface stays **2**.

### Fixed

- Host accounts keep working across `dck up`: the env file of `[agents] host_profiles`
  is now bound through its per-project directory (`~/.config/dck/agents/<project>/env`,
  in the container `~/.dck/host/agentkit/hostenv/env`), not as a single file. Every
  `dck up` rewrites it atomically, and a single-file bind kept showing the old inode,
  so tokens went stale or unset in a running container until `--recreate`. The v0.3.0
  file `~/.config/dck/agents/<project>.env` is removed on the next `dck up`.
- A removed `state` volume no longer breaks `dck ssh` and `dck herdr add` (and `dck up`
  with Herdr on) behind a bare "sshd does not answer": the host key is pinned from the
  container itself through `docker exec` (new entrypoint helper `dck_host_key_pub`), and
  a changed key is re-pinned with a note. When the key cannot be read (an older image),
  a mismatch is named with the exact `ssh-keygen -R <alias> -f …` fix.

### Changed

- **Pins:** herdr-peers **v0.2.2** (`HERDR_PEERS_TAG`, verified by the sha256 of its
  `SHA256SUMS`): Codex lanes pass `--pane`, and `list` shows full machine ids.
- Agent tooling: the vendored `deepworkplan` skill moves to v7.6.0 and the AI Diff
  Reviewer skill to v3.3.9 (`skills-lock.json`, `.dwp/config.json`, AGENTS.md
  provenance), through the pack's own addon planner.
- Docs: no agent keys through Claude's bypass-permissions acknowledgement. A leftover one
  is escalated to the developer, who accepts it once per profile; folder trust is the only
  screen an agent may key through, and only on a pane it launched itself when
  `--trust-cwd` was unavailable (`docs/layers.md`, the `dck` skill, `docs/SECURITY.md`).

## [0.3.0] — 2026-10-11

Interface stays **2**: every new key is optional and off by default.

### Added

- **Containers can use the host's agent accounts** (`[agents] host_profiles = true`, host
  profile only — a repository's `dck.toml` cannot turn it on). `dck up` adds a runtime
  compose overlay, never written into the repository, that binds the host's
  coding-agents-kit profiles of the CLIs the repository installs (`[agents] clis`;
  claude, codex, pi, cline, grok, opencode — never cursor, whose profiles hold absolute
  host symlinks), one bind per profile, with `AGENTKIT_PROFILES_DIR` pointing at them;
  `[agents] host_profile_names` limits them to the profiles listed (`"claude@work1"`).
  Also the host's Codex home (`codex@default`) when codex is installed, and a generated
  env file (0600, under `~/.config/dck/agents/`) read-only with `AGENTKIT_ENV` pointing
  at it. Mounts are read-write only where the CLI writes, each reason documented and
  shown by the doctor. The env file has no implicit secret: only the Claude token of
  each shared Claude profile and the exact names in `[agents] host_env_keys`; with the
  option off nothing is copied. Values never appear in compose files, logs or the
  doctor; the names do.
- `dck doctor` reports the shared profiles with their mount mode and reason, the env
  file's names and, from the host's
  `ak profiles --json` (`profiles-v1`, coding-agents-kit v0.5.0+), the Claude profiles
  that log in through the macOS keychain without a token variable (with the fix:
  `claude setup-token`, then store it in ak's env file as `CLAUDE_CODE_OAUTH_TOKEN_<SUFFIX>`).
  `doctor --json` gains an optional `host_profiles` object (`profiles`, `mounts`, …).
- **Unattended agent launches.** With autonomy on, the entrypoint marks the app path as
  trusted for Claude and Codex at each start — in the container's own CLI homes and in
  shared host profiles — and writes Claude's bypass-permissions acknowledgement only in
  the container's own homes, never in a shared host profile. `AGENTKIT_PERMISSIONS=ask`
  writes neither. The Herdr fallback for a screen that still appears is documented.

### Changed

- **The agents layer installs coding-agents-kit v0.5.0** (`AGENTKIT_TAG`, verified by
  `AGENTKIT_SHA256`): accounts and quota (`ak usage`, `ak pick`), the per-profile Claude
  token (`CLAUDE_CODE_OAUTH_TOKEN_<SUFFIX>`) and `ak profiles --json` (`profiles-v1`),
  which `host_profiles` and `dck doctor` build on.
- **Pins:** herdr-peers **v0.2.1** (`HERDR_PEERS_TAG`, verified by the sha256 of its
  release `SHA256SUMS`) inside the images and for `dck host peers install`, and
  deepworkplan-vim **v0.7.0** (`DWP_VIM_TAG`, its tag commit and installer sha256) as
  the editor.
- With `host_profiles` on, `dck up` uses the compose backend (the overlay is a compose
  file the devcontainer CLI never reads).
- The test suite is PATH-hermetic: the developer's own `ak`, `herdr`, `herdr-peers`,
  `dck` and agent CLIs are hidden from every test, and `AGENTKIT_*`, `HERDR_*`,
  `CLAUDE_*`, `CODEX_*` and credential-shaped variables are cleared in the sandbox.

### Security

- Credential sharing is opt-in and documented in `docs/SECURITY.md`: Codex `auth.json`
  is shared read-write, so keep one active writer per account.

Upgrade: install v0.3.0, then (optionally) set `[agents] host_profiles = true` in your
host profile and `dck up --recreate`.

## [0.2.11] — 2026-10-11

### Fixed

- The layout also closes the workspace Herdr's server opens before it when that workspace is
  named after the app path ("app" for `/app`): once v0.2.9 pointed `new_cwd` there, Herdr
  stopped naming it "~". Still only when it holds one pane and no agent.

## [0.2.10] — 2026-10-11

### Changed

- **The agents layer installs coding-agents-kit v0.4.0** (`AGENTKIT_TAG`, verified by
  `AGENTKIT_SHA256`): `ak usage` shows the quota and usage of every account and profile,
  and `ak setup` probes, verifies and repairs the kit, inside the container as on the host.

### Fixed

- The agents layer runs the `ak` it just installed, not whichever `ak` is first on `PATH`
  (an older copy in an image, or the host's during the tests).

Upgrade with `dck init` and `bash dev.sh rebuild`.

## [0.2.9] — 2026-10-11

### Changed

- **The Herdr layout is App · Editor · Development · Agents.** The first workspace is now
  App (an existing Home is renamed on `--keep`), and the `~` workspace Herdr's server opens
  in the home directory before the layout runs is closed while it still holds one idle pane.
- **Every workspace and pane opens in the app path.** Herdr's `new_cwd` follows `dck.toml`
  `workspace` (the image's seeded `/workspace` is repaired), so panes opened later with
  Herdr's "new" start there too; `dck init` now defaults `workspace` to `/app`.

Upgrade with `dck init`, `bash dev.sh rebuild` and `bash dev.sh up` (or
`dck herdr layout --keep`).

## [0.2.8] — 2026-10-11

### Fixed

- Agents in Herdr panes have an SSH agent even when the Herdr client that attached
  forwarded none. Herdr then points `SSH_AUTH_SOCK` at a dangling link, so mesh hops,
  `herdr-peers reply` and git over SSH failed with `Permission denied (publickey)`. The
  login profile falls back to the host agent dck mounts, and the entrypoint repoints the
  dangling Herdr link at it. Upgrade with `dck init` and `bash dev.sh rebuild`.

## [0.2.7] — 2026-10-11

### Fixed

- A persisted JSON file that does not exist yet (or was left empty by an earlier version)
  starts as `{}` instead of an empty file: an empty `~/.claude.json` made Claude Code report
  its configuration as corrupt and stop on the first run in every new container. Upgrade with
  `dck init` and `bash dev.sh rebuild`; empty files already on a volume are repaired at start.

## [0.2.6] — 2026-10-11

Upgrade with `dck init` (re-renders the vendored entrypoint), `bash dev.sh rebuild`, then
`dck herdr mesh` (or `dck up`).

### Fixed

- **herdr-peers replies across machines.** An ask carries its reply address as
  `<machine id>:<pane>`, the id the asker has in its own Herdr catalog; containers minted new
  ids with `herdr machine add`, so a reply could not name the machine that asked. The mesh
  now pushes the host's catalog entries (id, label, target, session, enabled) for every
  machine the container can reach — every dck container including itself, the host's other
  loopback machines with a pinned key and the host's own entry — and the container's Herdr
  catalog becomes that copy (atomically, the previous file kept as `.dck-bak`). The ssh side
  gains a block for the container itself.
- **The host's own entry.** The host peer is the host's catalog entry that resolves to the
  listener; when none exists, `dck host listener enable` and `dck herdr mesh` register
  `dck-host` once (Host block with the dck key and the listener's pinned host key, then
  `herdr machine add`).

### Added

- `dck doctor` reports the host's Herdr catalog (entries, dck machines mirrored, the host's own
  entry) and flags a missing host self entry when the host is a peer.

## [0.2.5] — 2026-10-11

### Fixed

- `install.sh` is executable in the repository, so the documented `./devcontainer-kit/install.sh`
  works (it was mode 644 since v0.1 and failed with "permission denied"); the rendered `dev.sh`
  runs it through `bash` in `install-dck` regardless of the mode.

## [0.2.4] — 2026-10-11

Security patch for v0.2.3 (findings of its security review). Upgrade with `dck init`
(re-renders `dev.sh` and the vendored entrypoint), `bash dev.sh rebuild`, and — if you
enabled it — `dck host listener enable` again to rewrite the listener's configuration.

### Security

- **`dev.sh` without dck** runs a preflight mirroring dck's (`up`, `build`, `rebuild` refuse
  configuration that reaches the host unless `DCK_TRUST=1`), passes dck's compose project
  name (`-p`), and creates `.env` files only from regular, non-symlinked examples, never
  through a symlink or over an existing file.
- **`install-dck`** validates the rendered tag, checks `SHA256SUMS` against a digest
  embedded at render time when known (recorded by a verified `install-dck`), and requires
  `install.sh`, `bin/dck` and every `lib/` file to be covered by the sums.
- **Host listener**: the dck key is authorized with `no-agent-forwarding,no-X11-forwarding,
  no-user-rc`; `sshd_config` adds `AllowAgentForwarding no`, `PermitUserRC no`,
  `PermitUserEnvironment no`, `PermitOpen none`, `GatewayPorts no` and keeps only
  `AllowStreamLocalForwarding local`; paths are quoted in `sshd_config` and XML-escaped in
  the launchd plist. The setup prompt (still `[Y/n]`) states that code in any running dck
  container can then open a shell on the Mac, and how to undo it.
- **Mesh**: a repository with `[herdr] mesh = false` ignores refreshes pushed by other
  repositories (marker on its state volume); labels pushed for every peer are sanitized
  and never start with `-`; aliases must start with a letter or digit and `ssh` gets `--`
  before them. `docs/SECURITY.md` states that host-catalog peers expose the host's loopback
  container inventory to dck containers.
- **`[ssh] authorized_extra`** paths never glob (validator and launcher).
- **Test hooks** are honoured only with `DCK_TEST=1`.
- **Host herdr-peers** counts as installed only with a completion marker written after the
  full verified copy; a partial tree is replaced.

## [0.2.3] — 2026-10-11

Agent mesh out of the box: agents in a dck container reach and answer agents on the host,
in the other dck containers and in the host's other loopback containers, and the reverse,
surviving `rebuild`. Interface stays 2; every new profile key is optional. Upgrade with
`dck init` (re-renders `dev.sh` and the vendored scripts), then `bash dev.sh rebuild`.

### Added

- **The host listener** (`dck host listener enable|disable|status`, macOS): a user-level
  sshd on 127.0.0.1 (default port 22033, its own ed25519 host key) that authorizes only the
  dck key, kept alive by a launchd agent. `dck setup` offers it once on a terminal and
  records the answer in the profile. Opt-in and documented as a trust boundary in
  `docs/SECURITY.md`.
- **`[host]` profile table**: `machine`, `listener = "dck" | "external" | "remote-login"`,
  `port`, `host_key`, `label`. `external` reuses a listener you already run (dck writes
  nothing on the host); `host_machine` stays as the alias of `[host] machine`.
- **Host-catalog peers** (`[mesh] external`, default on): the mesh also pushes the host's
  other Herdr machines on loopback ports 22000-22999 — for example containers another kit
  manages — pinned by the ed25519 key your `known_hosts` holds (unknown keys are skipped)
  and with their enabled/disabled state mirrored inside.
- **Refresh-all**: `dck herdr mesh` (and so `dck up`) re-applies the mesh to every other
  running dck container, so containers started earlier learn about later ones.
- **`[ssh] authorized_extra`**: public key files authorized in every container's dck block,
  for clients that log in with your own keys. Host profile only.
- **Host herdr-peers** (`dck host peers install|status`): installed by `dck setup` at the
  images' pin, verified like the images do; `dck agents` and `dck ask` use it.
  `dck doctor` reports it and coding-agents-kit (`ak`) on the host.
- **`dev.sh` without dck**: the rendered `dev.sh` runs the container verbs on plain
  `docker compose` when dck is absent, and `bash dev.sh install-dck` installs dck from the
  rendered tag, verified against that release's `SHA256SUMS`.

### Changed

- Herdr's saved machines (`~/.local/state/herdr/client`) live on the `state` volume, so
  machines registered inside a container survive `rebuild`.
- DeepWorkPlan Vim pinned to **v0.6.0** (tag, commit and installer SHA-256 from its release).

### Fixed

- Documentation audit: the host-profile docs name interface 2, `dck help` and the doctor
  docstring say interface 2, the agents layer docs name coding-agents-kit v0.3.0 installed
  from its verified tarball, and the launcher and image docs list `herdr mesh|layout`,
  `doctor --strict` and the herdr-peers checksum pin.
- The layers test counts `git clone` calls only, so an environment git shim no longer fails it.

## [0.2.2] — 2026-10-10

### Added

- **Your git SSH aliases inside the container** (`ssh_host_config`, default `true`). `dck up`
  and `dck rebuild` copy the concrete `Host` blocks of the host's `~/.ssh/config` (and its
  `Include` files) for git hosting services into the container — `HostName`, `Port`,
  `User`, the **public** half of each `IdentityFile`, and the host keys you already trust —
  so `git` with a remote such as `git@github.com-work:org/repo` uses the same key inside as
  on the host, through the host's agent. Only aliases whose key the agent holds are copied;
  on a terminal dck offers to `ssh-add` a missing one (`--apple-use-keychain` on macOS).
  Other hosts are opt-in, in the host profile only (`[ssh] host_extra`). No private key, no `ProxyCommand`/`ProxyJump`,
  no `Match` block and no loopback host ever reaches the container.

### Fixed

- Files the entrypoint writes into `~/.ssh` (the mesh, the aliases) belong to the container
  user again: `~/.ssh` is a symlink into the state volume and `chown -R` did not follow it.

## [0.2.1] — 2026-10-09

Fixes from the v0.2.0 local review. Upgrade with `dck init` (re-renders the compose agent
socket block and the vendored scripts) then `bash dev.sh rebuild`.

### Security

- **The mesh never forwards the agent.** Peers inside a container get `ForwardAgent no`;
  each container already reaches the host agent through its own socket.
- **The trust path between containers is documented and switchable.** `docs/SECURITY.md`
  now lists the agent socket (container → host) and the mesh (container → other dck
  containers) as trust boundaries. New `[herdr] mesh` (default `true`) turns the mesh off;
  the dck key is loaded into the agent only by the mesh, never into the macOS Keychain.
- **The agent socket bind never creates a host path** (`create_host_path: false`). dck
  always sets `DCK_HOST_SSH_AUTH_SOCK` itself, by Docker provider: Docker Desktop and
  OrbStack share the host agent, a native Linux engine mounts `$SSH_AUTH_SOCK`, other
  providers (colima, podman) get `/dev/null` with a note. A repository compose `.env` that
  sets it, or the bind with `ssh_agent = false`, needs `--trust`.
- On a Linux host the entrypoint no longer changes the host agent socket's group and mode.
- herdr-peers: every installed file must be listed in the release `SHA256SUMS`; symlinks
  are refused.

### Fixed

- `dck herdr mesh` pushes the peers' host keys: they are read under the `HostKeyAlias`
  dck pins with (plain or hashed), not only as `[127.0.0.1]:<port>`.
- `dck rebuild` exports the host agent socket on Linux like `dck up`.
- Commit signing is copied into the container only when it can work there (SSH signing; a
  `.pub` path becomes a `key::` literal), and the entrypoint skips signing settings that
  cannot work inside (a `.env` written by v0.2.0). openpgp signing no longer breaks every
  commit.
- The skill directories are created as the container user; v0.2.0's root-owned
  `~/.agents` / `~/.claude` are given back at the next start.
- The agents-layer opt-out lives in the service `.env` (the commented compose line was
  invalid YAML when uncommented).
- The mesh is skipped on a Linux host, where peers' loopback ports are unreachable from a
  container, instead of reporting them reachable.
- Host users with a dot (`jane.doe`) are accepted on both sides of the mesh.
- `host_machine` is documented as what it does since v0.2.0.

## [0.2.0] — 2026-10-09

**Interface 2.** A repository's container is self-contained: no shared base image.

### Changed — breaking

- **The template renders a repository's own container.** `docker/local/<service>/Dockerfile`
  starts FROM the flavour's official image pinned by digest (node 24, python 3.13 or
  debian; `base_image` in dck.toml overrides it with another digest pin) and copies the
  build steps vendored into `docker/local/<service>/dck/` (byte copies of the kit's files,
  stamped with its version). Compose passes no base image; nothing depends on
  `ghcr.io/dailybothq/devcontainer-kit-base`, whose publishing stays optional.
- **dck.toml schema v2.** A v1 file is migrated by `dck init` (interface line, `image_tag`
  removed). New keys: `base_image`, `ssh_agent`, `herdr.layout`. `--image-tag` is gone;
  `--no-digest` is accepted and ignored.
- **doctor schema v2.** `repo.kit_version` and `repo.vendored` replace `image_tag` and
  `digest_match`; drift compares the kit a repository was rendered with.
- **Agents in autonomy by default.** The agents layer installs coding-agents-kit
  **v0.3.0** from its release tarball verified against a pinned sha256 (no git clone),
  the CLIs through `ak install` (pinned and verified by ak), and turns on the `classic`
  (`claudex`, …) and `providers` (`claude-glm`, `codex-glm`, …) presets. ak launches
  agents in autonomy by default — the container is the sandbox; the template spells no
  autonomy flag and documents the `AGENTKIT_PERMISSIONS=ask` opt-out.

### Added

- **`dev.sh`**, rendered at the repository root: `bash dev.sh up` (setup on the first
  run), `shell`, `rebuild`, `herdr`, `herdr-layout`, `agents`, `ask`, … over `dck`. A
  repository's own `dev.sh` without dck markers is kept.
- **Git over SSH through the host's agent**: the Docker Desktop socket (or
  `$SSH_AUTH_SOCK` on Linux) as `SSH_AUTH_SOCK`; the git identity from `DCK_GIT_*`, which
  `dck setup` fills from the host's git config; GitHub's published host keys pinned.
  No key file, no host `~/.ssh` or `~/.gitconfig` mount.
- **Herdr both ways**: herdr-peers (verified against its release `SHA256SUMS`) and Herdr's
  skill in every image, linked into each agent's skills; `dck herdr mesh` (run by
  `dck up`) makes the other dck containers — and the host, with `host_machine` — reachable
  from inside with no private key in the container; `dck agents` / `dck ask`.
- **The standard Herdr sidebar** inside every container — Home · Editor · Development
  (server | tests) · Agents (Agent 1..4) — via `dck herdr layout [--keep|--reset]`, run
  by `dck up` with `--keep`; `[herdr] layout = "none"` turns it off.
- **The `dck-dockerfile` skill** (`dck --skill dck-dockerfile`): detect or ask the
  runtime, ports and agents, render, validate with a real build, report.
- Non-login shells (docker exec, editor terminals) get the user tool PATH (`ak`, `nvim`).
- README: the **acceptance checklist** a repository verifies after `bash dev.sh up`.

## [0.1.6] — 2026-10-09

Interface stays **1**. Editor plugins pinned to commits (deepworkplan-vim v0.5.1).

### Changed

- Base images install deepworkplan-vim **v0.5.1** (commit
  `04dcbcbdb9760082915f3c17ac28a910983e7b0e`, installer SHA-256 `b0c531f6…`). The release
  pins every plugin and pckr to a commit in `pckr/lockfile.lua`, and `--strict` now fails the
  build when a plugin is away from its pin, so two builds of the same pins install the same
  plugin code. The "plugins come from each default branch" known limit is closed
  (`docs/SECURITY.md`).

## [0.1.5] — 2026-10-09

Interface stays **1**. Editor install through deepworkplan-vim's official installer.

### Changed

- Base images install deepworkplan-vim **v0.5.0** (commit
  `3b9c79a52f50ee7d3fd103e31c1a307bad661e59`) through its official installer instead of a
  hand-written clone: the versioned release asset (the file vim.deepworkplan.com serves) is
  checked against a pinned SHA-256 (`DWP_VIM_INSTALLER_SHA256`) and run as `dev` with
  `--version 0.5.0 --skip-packages --strict`, in its own image layer (`images/common/editor.sh`).
  Plugins are now installed at build time — `nvim` starts ready — instead of on first launch.
  The image keeps its own system-wide, SHA-256-pinned Neovim (the installer's `--nvim` is not used).
- Every flavour adds `tar`, `gzip`, `lua5.4` and `fontconfig`; `node-24` and `debian` add
  `python3-venv`; `python-3.13` and `debian` add Debian's `nodejs`/`npm` (for the editor's
  plugins only).
- The agents layer installs the pinned Node when `node` is missing **or older than the pinned
  major**, so Debian's `nodejs` never stands in for it.
- Image sizes grow with the baked-in plugins and their runtime dependencies (arm64, uncompressed):
  `node-24` 840 → 956 MB, `python-3.13` 732 → 1074 MB, `debian` 689 → 999 MB (most of the last
  two is Debian's `nodejs`/`npm`).
- The baked-in plugins are **not pinned** by this repository (deepworkplan-vim lists them without
  commits); `docs/SECURITY.md` records it as a known limit.
- Contributor tooling (not shipped): the repository vendors DeepWorkPlan **v7.0.1** and the AI
  Diff Reviewer **v3.3.0** (local review with `.review/extension.md`), adds the `dwp-*` command
  delegators, agent personas and catalogs under `.agents/`, and tracks the addon registry
  `.dwp/config.json`.

## [0.1.4] — 2026-10-09

Interface stays **1**. Editor pin only.

### Changed

- Base images install deepworkplan-vim **v0.4.1** (was v0.3.1), verified against commit
  `13db97c9691a864dadebf649fb656a55e6273f91`, matching the ecosystem's editor pin.

## [0.1.3] — 2026-10-09

Interface stays **1**. Repository standard and a doctor fix; no behaviour change for
`dck.toml`, the template or the images.

### Added

- Public-repository standard: `CONTRIBUTING.md`, `SECURITY.md` (policy), `CODE_OF_CONDUCT.md`
  (Contributor Covenant 2.1), `CLAUDE.md` → `AGENTS.md`, issue and pull-request templates,
  `CODEOWNERS`, Dependabot for GitHub Actions.
- `scripts/check-public-hygiene.sh` + `.public-hygiene-allow`: fails CI on personal paths,
  private names and secret patterns in tracked files (never printing the match).
- Release workflow: an annotated tag publishes the GitHub release with this CHANGELOG's
  notes and `SHA256SUMS` (`scripts/release-sums.sh`, `scripts/release-notes.sh`).

### Fixed

- `dck doctor` no longer reports a stuck Docker engine (`docker info` exiting 0 with its
  error on stdout) as an answering daemon.

## [0.1.2] — 2026-10-09

Interface stays **1**. Use it instead of 0.1.1 when you enable the agents layer.

### Fixed

- Agents layer: `ak install <cli>` for npm-distributed CLIs (codex, pi, cline …)
  failed for the dev user because Node's global prefix is root's. The layer now sets
  the dev user's npm prefix to `~/.local` (`~/.npmrc`, already on the login PATH).
  Verified in real python-3.13 and node-24 images with coding-agents-kit v0.1.1.
- `dck doctor` no longer reports the Docker daemon as answering when `docker info`
  exits 0 with empty fields.

## [0.1.1] — 2026-10-09

Security release; **use it instead of 0.1.0**. Interface stays **1** (additive).

### Security

- `dck ssh` and Herdr machines connect (and forward your SSH agent) only to
  127.0.0.1; a repository-chosen `bind` can no longer redirect the agent. The SSH
  include accepts only `HostName 127.0.0.1`.
- `up`/`start`/`build`/`rebuild` refuse a repository configuration that reaches the
  host (`initializeCommand`, `privileged`, `cap_add`, host namespaces, devices, the
  Docker socket, bind mounts or compose files outside the repository) unless you pass
  `--trust` / `DCK_TRUST=1`.
- `dck init` backups are created with `O_EXCL|O_NOFOLLOW` (never through a planted link).
- The compose overlay quotes values and escapes `$` (no YAML injection, no host
  variable interpolation into the container).
- `.env` handling acts only on regular files inside the repository; symlinked
  `.env`/compose/devcontainer files are ignored or refused; a compose project not
  named after the repository is announced.
- The entrypoint keeps the Herdr config owned by the dev user and writes its temp
  file with `O_EXCL|O_NOFOLLOW`; the images workflow passes the tag through `env`.

### Changed

- The agents layer pins coding-agents-kit **v0.1.1** (its v0.1.0 had a symlink-escape
  issue; ecosystem contract amendment A2).

### Fixed

- A dck key whose `.pub` was deleted is repaired with `ssh-keygen -y`.

## [0.1.0] — 2026-10-09

Superseded by 0.1.1 (security fixes).

First public release. **Interface 1** (`dck doctor --json` → `"interface": 1`).

### Added

- `dck` / `devcontainer-kit` launcher: `init`, `setup`, `up`, `down`, `stop`, `start`,
  `restart`, `ps`, `logs`, `shell`, `exec`, `build`, `rebuild`, `config`, `ports`,
  `ssh`, `doctor`, `herdr add|status|repair|remove`, `--skill`, `--version`.
  `devcontainer up/exec` when `@devcontainers/cli` is installed, compose otherwise;
  never `--remove-orphans`; refuses the directory-name default compose project.
- Dev Container template rendered by `dck init`: managed blocks, owned
  `devcontainer.json` keys and in-place `dck.toml` edits; diff + consent + backup
  for any change to an existing file; base image pinned by digest.
- `.devcontainer/dck.toml` and the host profile `~/.config/dck/profile.toml`, with
  JSON Schemas (`docs/schema/`).
- Base images `ghcr.io/dailybothq/devcontainer-kit-base:{python-3.13,node-24,debian}-v0.1.0`
  (amd64 + arm64): gh, Herdr, Neovim + deepworkplan-vim, hardened sshd without baked
  host keys, user `dev` (uid 1000) — no coding-agent CLI. One pin file with SHA-256
  checksums; nightly rebuilds as `<flavour>-nightly`.
- Entrypoint library: `dck_persist`, `dck_env_profile`, `dck_sshd`,
  `dck_authorize_keys`, `dck_herdr_config`, `dck_repo_hook`, `dck_layer_persist`,
  `dck_start`.
- Opt-in layers: `agents` (coding-agents-kit `v0.1.0`, one volume per CLI home),
  `dailybot`, `editor`.
- Herdr machines through a provenance-guarded `~/.ssh/config.d/dck` include with
  agent forwarding and per-alias host keys.
- `dck doctor --json` (schema `dck-doctor-v1`): runtime, repo, layers, ssh, herdr, drift.
- Agent skill `dck` (`skills/dck/SKILL.md`).
- `install.sh` (idempotent, `--no-rc`, `--uninstall`), test suite with unit scopes
  and a real-Docker integration scope, CI on Ubuntu and macOS.

[Unreleased]: https://github.com/DailybotHQ/devcontainer-kit/compare/v1.6.0...HEAD
[1.6.0]: https://github.com/DailybotHQ/devcontainer-kit/releases/tag/v1.6.0
[1.5.3]: https://github.com/DailybotHQ/devcontainer-kit/releases/tag/v1.5.3
[1.5.2]: https://github.com/DailybotHQ/devcontainer-kit/releases/tag/v1.5.2
[1.5.1]: https://github.com/DailybotHQ/devcontainer-kit/releases/tag/v1.5.1
[1.5.0]: https://github.com/DailybotHQ/devcontainer-kit/releases/tag/v1.5.0
[1.4.4]: https://github.com/DailybotHQ/devcontainer-kit/releases/tag/v1.4.4
[1.4.3]: https://github.com/DailybotHQ/devcontainer-kit/releases/tag/v1.4.3
[1.4.2]: https://github.com/DailybotHQ/devcontainer-kit/releases/tag/v1.4.2
[1.4.1]: https://github.com/DailybotHQ/devcontainer-kit/releases/tag/v1.4.1
[1.4.0]: https://github.com/DailybotHQ/devcontainer-kit/releases/tag/v1.4.0
[1.3.0]: https://github.com/DailybotHQ/devcontainer-kit/releases/tag/v1.3.0
[1.2.0]: https://github.com/DailybotHQ/devcontainer-kit/releases/tag/v1.2.0
[1.1.2]: https://github.com/DailybotHQ/devcontainer-kit/releases/tag/v1.1.2
[1.1.1]: https://github.com/DailybotHQ/devcontainer-kit/releases/tag/v1.1.1
[1.1.0]: https://github.com/DailybotHQ/devcontainer-kit/releases/tag/v1.1.0
[1.0.1]: https://github.com/DailybotHQ/devcontainer-kit/releases/tag/v1.0.1
[1.0.0]: https://github.com/DailybotHQ/devcontainer-kit/releases/tag/v1.0.0
[0.3.7]: https://github.com/DailybotHQ/devcontainer-kit/releases/tag/v0.3.7
[0.3.6]: https://github.com/DailybotHQ/devcontainer-kit/releases/tag/v0.3.6
[0.3.5]: https://github.com/DailybotHQ/devcontainer-kit/releases/tag/v0.3.5
[0.3.4]: https://github.com/DailybotHQ/devcontainer-kit/releases/tag/v0.3.4
[0.3.3]: https://github.com/DailybotHQ/devcontainer-kit/releases/tag/v0.3.3
[0.3.2]: https://github.com/DailybotHQ/devcontainer-kit/releases/tag/v0.3.2
[0.3.1]: https://github.com/DailybotHQ/devcontainer-kit/releases/tag/v0.3.1
[0.3.0]: https://github.com/DailybotHQ/devcontainer-kit/releases/tag/v0.3.0
[0.2.11]: https://github.com/DailybotHQ/devcontainer-kit/releases/tag/v0.2.11
[0.2.10]: https://github.com/DailybotHQ/devcontainer-kit/releases/tag/v0.2.10
[0.2.9]: https://github.com/DailybotHQ/devcontainer-kit/releases/tag/v0.2.9
[0.2.8]: https://github.com/DailybotHQ/devcontainer-kit/releases/tag/v0.2.8
[0.2.7]: https://github.com/DailybotHQ/devcontainer-kit/releases/tag/v0.2.7
[0.2.6]: https://github.com/DailybotHQ/devcontainer-kit/releases/tag/v0.2.6
[0.2.5]: https://github.com/DailybotHQ/devcontainer-kit/releases/tag/v0.2.5
[0.2.4]: https://github.com/DailybotHQ/devcontainer-kit/releases/tag/v0.2.4
[0.2.3]: https://github.com/DailybotHQ/devcontainer-kit/releases/tag/v0.2.3
[0.2.2]: https://github.com/DailybotHQ/devcontainer-kit/releases/tag/v0.2.2
[0.2.1]: https://github.com/DailybotHQ/devcontainer-kit/releases/tag/v0.2.1
[0.2.0]: https://github.com/DailybotHQ/devcontainer-kit/releases/tag/v0.2.0
[0.1.6]: https://github.com/DailybotHQ/devcontainer-kit/releases/tag/v0.1.6
[0.1.5]: https://github.com/DailybotHQ/devcontainer-kit/releases/tag/v0.1.5
[0.1.4]: https://github.com/DailybotHQ/devcontainer-kit/releases/tag/v0.1.4
[0.1.3]: https://github.com/DailybotHQ/devcontainer-kit/releases/tag/v0.1.3
[0.1.2]: https://github.com/DailybotHQ/devcontainer-kit/releases/tag/v0.1.2
[0.1.1]: https://github.com/DailybotHQ/devcontainer-kit/releases/tag/v0.1.1
[0.1.0]: https://github.com/DailybotHQ/devcontainer-kit/releases/tag/v0.1.0
