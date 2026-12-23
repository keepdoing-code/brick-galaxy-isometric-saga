#!/bin/bash
cd "$(dirname "$0")"
open "$(pwd)/tools-godot/Godot.app" --args --path "$(pwd)" --editor
