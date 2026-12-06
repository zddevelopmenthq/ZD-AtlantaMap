[![ZD-AtlantaMap](./banner.png)](https://zddevelopment.dpdns.org)

<div align="center">

# ZD-AtlantaMap

Custom Atlanta-Inspired Map & Postal System for FiveM

![Version](https://img.shields.io/badge/Version-3.3-8B22DD?style=for-the-badge)

[![Discord](https://img.shields.io/badge/Join-Discord-5865F2?style=for-the-badge&logo=discord)](https://discord.gg/3QkmWJbVJv)
[![Website](https://img.shields.io/badge/Visit-Website-8B22DD?style=for-the-badge)](https://zddevelopment.dpdns.org)
[![Download](https://img.shields.io/badge/Download-Map-white?style=for-the-badge&logo=github)](https://github.com/zddevelopmenthq/ZD-AtlantaMap/releases)

</div>

## About

ZD-AtlantaMap adds Atlanta-inspired street names, districts and a custom postal system to the native FiveM map.

## Features

- 300 postal codes (301–600)
- Atlanta-inspired street and district names
- Native pause menu map integration
- Postal GPS command
- Configurable label spacing
- Customizable colors and text sizes
- Shared map and GPS coordinates
- Standalone resource
- No ESX or SQL required

## Installation

1. Remove any older Atlanta map resources or conflicting postal scripts.
2. Download and extract the resource into your resources folder.
3. Add the following to your server.cfg:

```cfg
ensure ZayDaDev-AtlantaMap
```

4. Restart your server.
5. Open the pause menu map and test the postal command.

## Commands

| Command | Description |
|---------|-------------|
| /postal 450 | Sets a GPS waypoint to postal 450 |
| /postal | Displays command usage |

Postal codes range from 301 to 600.

## Configuration

Edit config.lua to customize:

- Postal coordinates
- Street visibility
- Postal spacing
- Label sizes
- Map colors and tint
- Minimap visibility

All postal codes remain usable even when their labels are hidden.

## Troubleshooting

- Disable conflicting map resources.
- Check the F8 console for overlay errors.
- Adjust postal coordinates if waypoints are inaccurate.
- Set pauseMapOnly = false if pause menu labels do not appear.

New postal coordinates are approximate and should be verified in-game.

## Support

Discord: https://discord.gg/3QkmWJbVJv

Website: https://zddevelopment.dpdns.org

## Credits

Developed by ZayDaDev

Published by ZD Development

Scaleform component: [OffSey - Off-MapText](https://github.com/OffSey/Off-MapText)

The upstream Scaleform component retains its GPLv3 license.

---

If you enjoy this resource, consider starring the repository.
