#!/bin/sh

set -e

scripts/build-single-file.sh .darklua-bundle.json build/heck.luau
scripts/build-roblox-model.sh .darklua.json build/heck.rbxm
