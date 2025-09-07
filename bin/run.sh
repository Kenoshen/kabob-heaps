#!/bin/sh

# compile the app using the settings in compile.hxml
haxe compile.hxml
# run the app as a HaxeLink app (requires you have HaxeLink setup)
hl main.hl