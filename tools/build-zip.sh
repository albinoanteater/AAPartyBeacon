#!/bin/sh
# Builds AAPartyBeacon.zip from the current commit. It extracts to a folder
# named AAPartyBeacon, which WoW needs to match the .toc file.
set -e
cd "$(dirname "$0")/.."
git archive --format=zip --prefix=AAPartyBeacon/ -o AAPartyBeacon.zip HEAD -- \
    AAPartyBeacon.toc Core.lua Beacon.lua Options.lua Bindings.xml Media LICENSE README.md
