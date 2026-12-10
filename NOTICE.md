# NOTICE

This repository packages and redistributes upstream software published by the
[goose project](https://github.com/aaif-goose/goose). The Apache-2.0 license in
[`LICENSE`](LICENSE) covers the OCX pipeline files authored here. It does
**not** cover any upstream-derived asset — each package's redistributed bytes
carry their own license, recorded below.

The package logo is reproduced for catalog identification only, under
nominative fair use. The mark remains the property of its owners and no
endorsement is implied.

| Package | GHCR path | Upstream SPDX |
|---|---|---|
| `goose` | `ghcr.io/ocx-contrib/aaif-goose/goose` | `Apache-2.0` |

---

## `goose`

Upstream: <https://github.com/aaif-goose/goose>
Published to `ghcr.io/ocx-contrib/aaif-goose/goose`.

| Component | SPDX | Holder |
|---|---|---|
| goose (`goose`) | **Apache-2.0** | Copyright 2024 Block, Inc. (per the appendix of upstream's [`LICENSE`](https://github.com/aaif-goose/goose/blob/main/LICENSE)); the project is now governed under the AAIF as `aaif-goose/goose` |

Permissive. The id is confirmed by GitHub's license API for `aaif-goose/goose`
(`Apache-2.0`) and by upstream's own `LICENSE`. Upstream ships no separate
`NOTICE` file. The CLI release archives contain only the executable, so the
license text is not carried inside the bundle; it is available at the URL
above for every version (tag `vX.Y.Z`).

No modifications are made to any upstream artifact in this repository; they are
republished byte-for-byte inside an OCX bundle (the archive wrapper is the only
thing removed).

### Logo

`logo.svg` is upstream's own goose icon, taken unmodified from
[`ui/desktop/src/images/icon.svg`](https://github.com/aaif-goose/goose/blob/main/ui/desktop/src/images/icon.svg)
in the Apache-2.0 repository; `logo.png` is a 512 px render of it. The goose
name and mark remain the property of their owners and are used here for catalog
identification only.
