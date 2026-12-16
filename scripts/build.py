from pathlib import Path
import json
import zipfile

root = Path(__file__).resolve().parents[1]
info = json.loads((root / "info.json").read_text())
assert info["name"] == "aai-loaders-py-stacking"
assert info["factorio_version"] == "2.1"
assert "aai-loaders >= 0.3.0" in info["dependencies"]
assert (root / "data-final-fixes.lua").is_file()
files = ["info.json", "data-final-fixes.lua", "settings.lua", "control.lua", "LICENSE",
         "NOTICE.md", "README.md", "changelog.txt", "thumbnail.png"]
files += [str(p.relative_to(root)) for folder in ("migrations", "locale")
          for p in (root / folder).rglob("*") if p.is_file()]
prefix = f'{info["name"]}_{info["version"]}'
out = root / "dist"
out.mkdir(exist_ok=True)
archive = out / f"{prefix}.zip"
with zipfile.ZipFile(archive, "w", zipfile.ZIP_DEFLATED) as z:
    for name in sorted(files):
        z.write(root / name, f"{prefix}/{name}")
with zipfile.ZipFile(archive) as z:
    assert z.testzip() is None
print(archive)
