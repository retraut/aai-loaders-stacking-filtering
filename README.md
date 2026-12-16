# AAI Loaders - pY Stacking and Filtering

Adds optional stacking, lane-filtering, and combined variants to AAI Loaders for Pyanodons. Uses py-stack-inserter and py-transport-belt-capacity-1 for stacking. Requires pY and AAI Loaders. Without Space Age, enable the pY-recommended Enable All Feature Flags mod for belt stacking. Keep AAI Loaders belt stacking mode off to use only the separate variants.

Disable previous AAI stacking/filtering forks before enabling this addon. Back up saves first. Existing variant prototype names are retained from the pY fork.

See NOTICE.md for attribution.

## Releases

Update the version in info.json and changelog.txt, then push a matching tag
such as `py-v0.1.1`. GitHub Actions builds the ZIP, creates a GitHub release
and uploads it to Factorio through the `factorio-portal` environment.
The environment requires the `FACTORIO_UPLOAD_API_KEY` secret with ModPortal
Upload Mods permission. Existing versions are rejected by the publish script.
