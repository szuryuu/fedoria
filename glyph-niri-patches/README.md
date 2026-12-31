# Glyph Niri patch series

- Upstream: https://github.com/yasakei/glyph-rice.git
- Base commit (`main`): `0995a7043000fdb3ebac20da6366bf831348df5b`
- License: GPL-3.0 (Glyph upstream)
- Contents: nine commits from the local `niri` branch, exported with `git format-patch main`.

Apply the series to a Glyph checkout at the base commit:

```sh
git switch -c niri 0995a7043000fdb3ebac20da6366bf831348df5b
git am /path/to/fedoria/glyph-niri-patches/*.patch
```
