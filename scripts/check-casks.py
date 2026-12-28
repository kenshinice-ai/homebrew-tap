#!/usr/bin/env python3
"""Compare every cask in Casks/ with its GitHub release.

Fails when a cask's checksum differs from the published file, when that file is missing, or when the
app has a newer release than the cask. Standard library only. Set GITHUB_TOKEN to avoid rate limits.

    python3 scripts/check-casks.py [cask ...]
"""
import json
import os
import re
import sys
import urllib.error
import urllib.request
from pathlib import Path

CASKS = Path(__file__).resolve().parent.parent / "Casks"
DOWNLOAD = re.compile(r"https://github\.com/([^/]+/[^/]+)/releases/download/([^/]+)/([^/]+)")


def stanza(text, name):
    found = re.search(rf'^  {name} "([^"]*)"', text, re.M)
    if not found:
        raise ValueError(f"no {name}")
    return found.group(1)


def release(repo, path):
    request = urllib.request.Request(f"https://api.github.com/repos/{repo}/releases/{path}",
                                     headers={"Accept": "application/vnd.github+json",
                                              "User-Agent": "check-casks"})
    if token := os.environ.get("GITHUB_TOKEN"):
        request.add_header("Authorization", f"Bearer {token}")
    with urllib.request.urlopen(request, timeout=30) as reply:
        return json.load(reply)


def problems(text, fetch=release):
    """What is wrong with one cask, as a list of sentences. Empty means nothing."""
    version, sha256 = stanza(text, "version"), stanza(text, "sha256")
    url = stanza(text, "url").replace("#{version}", version)
    match = DOWNLOAD.fullmatch(url)
    if not match:
        return [f"the download is not a GitHub release file: {url}"]
    repo, tag, name = match.groups()

    found = []
    try:
        assets = {asset["name"]: asset for asset in fetch(repo, f"tags/{tag}")["assets"]}
    except urllib.error.HTTPError as error:
        if error.code != 404:
            raise
        return [f"{repo} has no release {tag}"]
    if name not in assets:
        found.append(f"release {tag} has no file {name}")
    elif not (digest := assets[name].get("digest")):
        found.append(f"GitHub gives no checksum for {name}")
    elif digest != f"sha256:{sha256}":
        found.append(f"checksum differs: the cask says {sha256}, GitHub says {digest}")

    # A cask switched off on purpose may stay behind.
    if not re.search(r"^  disable! ", text, re.M):
        latest = fetch(repo, "latest")["tag_name"]
        if latest != tag:
            found.append(f"the cask is at {tag}, the latest release is {latest}")
    return found


def main(names):
    paths = [CASKS / f"{name}.rb" for name in names] or sorted(CASKS.glob("*.rb"))
    if not paths:
        sys.exit("no casks found")
    failed = False
    for path in paths:
        try:
            found = problems(path.read_text(encoding="utf-8"))
        except (OSError, ValueError) as error:  # URLError is an OSError
            found = [f"could not check: {error}"]
        failed = failed or bool(found)
        print(f"{'✗' if found else '✓'} {path.stem}")
        for line in found:
            print(f"    {line}")
    sys.exit(1 if failed else 0)


if __name__ == "__main__":
    main(sys.argv[1:])
