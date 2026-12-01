"""Update the cask from the latest stable nightly-labs/openbot GitHub release."""

import json
import re
from pathlib import Path
from urllib.request import urlopen


REPOSITORY = "nightly-labs/openbot"
RELEASES = f"https://github.com/{REPOSITORY}/releases"
LATEST_RELEASE = f"https://api.github.com/repos/{REPOSITORY}/releases/latest"
CASK = Path(__file__).resolve().parents[1] / "Casks" / "openbot.rb"
VERSION = r"[0-9]+\.[0-9]+\.[0-9]+"


def update_cask(source, release):
    tag = release["tag_name"]
    if release["draft"] or release["prerelease"] or not re.fullmatch(f"v{VERSION}", tag):
        raise ValueError(f"Expected a stable OpenBot release, got {tag!r}")

    version = tag[1:]
    current = re.search(rf'^  version "({VERSION})"$', source, re.MULTILINE)
    if not current:
        raise ValueError("Could not find the cask version")
    if tuple(map(int, version.split("."))) < tuple(map(int, current[1].split("."))):
        return source

    assets = {asset["name"]: asset for asset in release["assets"]}
    updated = source.replace(current[0], f'  version "{version}"', 1)
    for architecture, suffix in (("arm", "arm64"), ("intel", "x64")):
        filename = f"OpenBot-{version}-{suffix}.dmg"
        asset = assets.get(filename, {})
        digest = re.fullmatch(r"sha256:([a-f0-9]{64})", asset.get("digest") or "")
        if (
            asset.get("state") != "uploaded"
            or asset.get("browser_download_url") != f"{RELEASES}/download/{tag}/{filename}"
            or not digest
        ):
            raise ValueError(f"{tag} is missing a published {filename} or its SHA-256")

        updated, count = re.subn(
            rf'({architecture}: +")[a-f0-9]{{64}}(")',
            lambda match: f"{match[1]}{digest[1]}{match[2]}",
            updated,
        )
        if count != 1:
            raise ValueError(f"Expected one {architecture} checksum in the cask")

    if version == current[1] and updated != source:
        raise ValueError(f"Upstream changed the checksums for existing version {version}")
    return updated


def main():
    with urlopen(LATEST_RELEASE, timeout=30) as response:
        release = json.load(response)

    source = CASK.read_text(encoding="utf-8")
    updated = update_cask(source, release)
    if updated == source:
        print("The cask is up to date.")
        return

    CASK.write_text(updated, encoding="utf-8")
    print(f"Updated the cask to {release['tag_name']}.")


if __name__ == "__main__":
    main()
