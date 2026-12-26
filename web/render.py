#!/usr/bin/env python3
"""Fills the page's package list from the index: render.py <site>.

Reads <site>/Packages and writes <site>/index.html, so that the page always
shows what the repository holds. The logo and setup.sh go beside it.
"""

import html
import pathlib
import shutil
import sys

site = pathlib.Path(sys.argv[1])
packages = {}
for block in (site / "Packages").read_text().strip().split("\n\n"):
    # Continuation lines of long fields start with a space.
    fields = dict(
        line.split(": ", 1)
        for line in block.splitlines()
        if ": " in line and not line.startswith(" ")
    )
    package = packages.setdefault(fields["Package"], {"arch": set()})
    package["arch"].add(fields["Architecture"])
    package["version"] = fields["Version"]
    package["about"] = fields.get("Description", "")
    package["url"] = fields.get(
        "Homepage", "https://lab.partoska.com/" + fields["Package"]
    )
if not packages:
    sys.exit("no packages in the index")

rows = []
for name, package in sorted(packages.items()):
    url, about, version = (
        html.escape(package[key]) for key in ("url", "about", "version")
    )
    arch = html.escape(", ".join(sorted(package["arch"])))
    rows.append(
        f'<li><a href="{url}">{html.escape(name)}</a>'
        f'<span class="version">{version}</span>'
        f'<span class="about">{about}</span>'
        f'<span class="arch">{arch}</span></li>'
    )

web = pathlib.Path(__file__).parent
page = (web / "index.html").read_text()
page = page.replace("@NAMES@", html.escape(" ".join(sorted(packages))))
page = page.replace("@PACKAGES@", "\n".join(rows))
(site / "index.html").write_text(page)
for name in ("logo.svg", "setup.sh"):
    shutil.copy(web / name, site)
