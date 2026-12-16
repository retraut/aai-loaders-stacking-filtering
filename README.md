# AAI Loaders - pY Stacking and Filtering

Pyanodons integration for the original AAI Loaders. Keeps one set of AAI
loaders, with belt stacking and per-lane filtering. Each loader costs twice
its pY base ingredients plus eight py-stack-inserters. Research requires the
corresponding AAI loader technology and py-transport-belt-capacity-1.

Requires AAI Loaders, Pyanodons, and belt stacking feature flags. Without Space
Age, use the pY-recommended Enable All Feature Flags mod.

Version 0.1.1 migrates the previous addon's stacking and lane-filtering
variants to the original AAI loader names, including items, recipes, and
hidden lubricant tanks. Back up your save before upgrading.

Per-lane filtering uses two filter slots. If an original AAI loader used
more than two filters, review its filters after upgrading.

## Releases

Update info.json and changelog.txt, then push a matching tag such as
`py-v0.1.1`. GitHub Actions builds the ZIP and publishes to GitHub and
Factorio using the factorio-portal environment.

See NOTICE.md for attribution.
