<h1 align="center">Jellyfin Playback Reporting Plugin</h1>
<h3 align="center">Community v18 fork</h3>

<p align="center">
Same plugin as <a href="https://github.com/jellyfin/jellyfin-plugin-playbackreporting">jellyfin/jellyfin-plugin-playbackreporting</a>, packaged as <strong>18.0.0.0</strong> so Jellyfin 10.11.9+ can run Custom Query again.
</p>

## Why this fork

Official catalog [v17 is stuck](https://github.com/jellyfin/jellyfin-plugin-playbackreporting/issues/133): GitHub tagged v18 (GetUsers fix for 10.11.9+) but [PR #131](https://github.com/jellyfin/jellyfin-plugin-playbackreporting/pull/131) was never merged, so the zip is still `17.0.0.0`. Custom Query then throws `MissingMethodException` on `IUserManager.get_Users()`.

This repo keeps the **same plugin GUID**, so Jellyfin treats 18.0.0.0 as an in-place update of the official plugin.

## Install from the catalog (recommended)

1. Jellyfin Dashboard → Plugins → Repositories → Add
2. Name: `Playback Reporting v18`
3. URL:

```
https://thomasdelorge.github.io/jellyfin-plugin-playbackreporting/manifest.json
```

4. Save and confirm the third-party repository warning
5. Catalog → Playback Reporting → Install / Update to **18.0.0.0**
6. Restart Jellyfin if prompted

Leave the official Jellyfin repository enabled. Catalogs are merged by GUID; the highest version wins.

## Build locally

Requires [.NET 9 SDK](https://dotnet.microsoft.com/download/dotnet/9.0) and [jprm](https://github.com/oddstr13/jellyfin-plugin-repository-manager) (`pip install jprm`).

```bash
# Linux / macOS
./scripts/build-plugin.sh 18.0.0.0
```

```powershell
# Windows
.\scripts\build-plugin.ps1
```

The zip lands in `artifacts/`. Sideloading DLLs by hand is not needed if you use the catalog URL above.

## Publish a release (maintainers)

GitHub Actions builds the zip with jprm, attaches it to the GitHub Release, and publishes `manifest.json` on GitHub Pages.

```bash
git tag v18
git push origin v18
```

First time only: GitHub → Settings → Pages → Deploy from branch `gh-pages` / root (the workflow also tries to enable this).

Rebuild an existing tag: Actions → **Publish plugin catalog** → Run workflow → tag `v18`.

## Upstream

Please prefer the official plugin once [PR #131](https://github.com/jellyfin/jellyfin-plugin-playbackreporting/pull/131) ships. Until then, this catalog is a drop-in v18.

## Licence

GPLv3. See [LICENSE](./LICENSE).
