# ZayDaDev Atlanta Map V3.3 — Clean Layout

## What it does
Adds Atlanta-inspired street/district labels and 300 postals (301–600) to the native map. Existing 301–420 coordinates are unchanged. New postals are approximate area coordinates, not verified road nodes. The map and GPS share the same config.lua coordinates.

## Install
1. Stop/remove the older Atlanta map resource and any conflicting postal script.
2. Extract this ZIP into your server resources folder.
3. Add `ensure ZayDaDev-AtlantaMap` to server.cfg (after chat if using default chat).
4. Restart the server. No ESX or SQL needed.
5. Open ESC > Map. Try `/postal 450` in chat. Check the GPS marker against the printed postal.

## Command
`/postal 450` sets a waypoint. Replace 450 with any code from 301 to 600. `/postal` shows usage. There is no `/postals` alias.

## Make the map cleaner or denser
Open config.lua. Increase minPostalSpacing to show fewer labels, or decrease it to show more. postalPadding controls the extra space around labels. Set showStreets=false to hide street names. All 300 postal codes still work even when their labels are hidden. District and street labels take priority over postal labels.

## Edit a postal
Open config.lua. Each entry is `{'450', x, y}`. Change x/y to your verified in-game location, keeping the code unique. Both the label and GPS update after restarting the resource. You can also change label sizes, colors and tint in this file. If you change the resource name, update server.cfg.

## Troubleshooting and testing
If the overlay does not appear, check F8 for DUI/overlay errors and disable conflicting maps. If a waypoint is off-road or in water, adjust the corresponding coordinate. New points were generated from approximate inland anchors and are not road-verified. Test the native overlay alignment, readability at different zoom levels, and waypoint locations in FiveM before release. Default chat is used for command feedback.

## Credits
Scaleform supplied by user; attributed to OffSey Off-MapText: https://github.com/OffSey/Off-MapText . GPLv3 license retained. Verify upstream source and license and provide corresponding source when redistributing the binary.

## Minimap visibility
The texture is always drawn. Native overlay opacity is switched when the pause menu opens/closes. If your client still hides the ESC labels, set pauseMapOnly = false in config.lua and restart the resource. This restores the V3.1 shared overlay on both maps. Test on your FiveM build before distribution.
