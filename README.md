# mirror-aaif-goose

OCX mirror for [goose](https://github.com/aaif-goose/goose), the open-source AI
agent. One repository, one spec directory per package.

| Package | Spec | Publishes to | Announced as | Upstream SPDX |
|---|---|---|---|---|
| [goose](https://github.com/aaif-goose/goose) | [`goose/mirror.yml`](goose/mirror.yml) | `ghcr.io/ocx-contrib/aaif-goose/goose` | `ocx.sh/aaif-goose/goose` | `Apache-2.0` |

Each upstream release is discovered, re-bundled, smoke-tested per
`(version, platform)` and only then pushed with cascade tags, after which the
result is announced into the OCX index.

## Layout

```
mirror-base.yml         repo-wide policy every spec inherits via `extends:`
goose/
├── mirror.yml          the spec — never at the repo root
├── metadata.json       bundle interface
├── CATALOG.md          → ocx package describe
└── tests/smoke.star    Starlark smoke test
logo.svg / logo.png     shared describe assets, 512px PNG
```

`LICENSE` and `NOTICE.md` are shared at the root.

⚠️ `extends:` is a **shallow** merge of top-level keys. A spec that restates a
block drops the base's version of it outright. `platforms:` is kept in
`goose/mirror.yml`, not the base, because the container matrix follows from the
package's own libc measurement.

## Platforms

Seven platform entries: both Linux arches in two flavours each, both macOS
arches and Windows x86_64 (upstream ships no Windows arm64 CLI).

Upstream ships a gnu and a musl build per Linux arch. The musl builds are
**fully static** (no `PT_INTERP`, no `DT_NEEDED`, measured on both arches), so
they take the **bare** `linux/<arch>` key and serve every Linux userland; the
gnu builds are dynamic (glibc 2.28, plus `libstdc++` / `libgcc_s`) and take
`linux/<arch>+libc.glibc`. A glibc host gets the gnu build (more specific), a
musl host the static one. The measurement is recorded above `assets:` in
`goose/mirror.yml`; the container legs (ubuntu + alpine + fedora on the bare
keys, ubuntu + fedora on the glibc keys) are what turn the claims into
evidence.

Deliberately not mirrored: the `-vulkan` / `-cuda` local-inference builds, the
desktop app (`Goose-*`, deb, rpm, flatpak), `goose-acp-*`, the `.tar.bz2` twins
and source archives. Every asset regex is anchored `^…$`.

## Editing

| File | Edit | Regenerate after |
|------|------|------------------|
| `mirror-base.yml`, `goose/mirror.yml` | hand | yes — see below |
| `goose/{metadata.json,CATALOG.md}`, `logo.*` | hand | — |
| `goose/tests/smoke.star` | hand | — |
| `.github/workflows/{mirror,describe,cascade,patch,announce-from-registry,verify-generated}*.yml` | **generated — never hand-edit** | re-run when a spec changes |

```bash
ocx-mirror package pipeline generate ci --spec goose/mirror.yml
```

**Name every spec.** `--spec` *appends* rather than replaces, so a command
naming a subset silently stops rendering the rest while staying green.

`verify-generated.yml` exits 65 on drift. If a generated workflow is wrong, the
spec or the renderer template is wrong — fix it there and regenerate.

Run `direnv allow` once to put the pinned toolchain on `PATH`, and invoke
`ocx-mirror` directly — never `ocx run -- ocx-mirror`, which pins
`OCX_BINARY_PIN` to the bootstrap `ocx` and false-reds the nested push.

## The binaries claim

Upstream's tarballs hold a bare `./goose` and the Windows zip a single
`goose-package/goose.exe`; `strip_components: 1` leaves the executable at the
content root on every platform, so the bundle's only PATH entry is a bare
`${installPath}`. `bin_scan` only looks *below* an `${installPath}/<dir>`
entry, so `mirror-base.yml` sets `bin_scan: off` and `goose/metadata.json`
hand-lists `binaries: ["goose"]`.

## Required secrets

| Secret | Use |
|--------|-----|
| `OCX_ANNOUNCE_TOKEN` | opens the index pull request from the `ocx-contrib/index` fork |
| `OCX_MIRROR_DISCORD_HOOK` | notify-stage Discord webhook URL |

(Inherited from the `ocx-contrib` org with visibility ALL. GHCR pushes use the
run's own `GITHUB_TOKEN` — no registry secret needed.)

## License

Apache-2.0 — see [`LICENSE`](LICENSE). Upstream assets are out of scope; each
package's redistribution license is recorded in [`NOTICE.md`](NOTICE.md).
goose is **Apache-2.0**.
