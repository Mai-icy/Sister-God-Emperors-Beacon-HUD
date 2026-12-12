# Sister - God Emperor's Beacon HUD

[简体中文](README.zh-CN.md)

A lightweight HUD mod for **Warhammer 40,000: Darktide** that displays the Sister Novitiate's **God Emperor's Beacon** stacks near the crosshair.

## Features

- Actual stack count, such as **18 / 25**, with an optional 25-segment bar.
- Gold highlighting at full stacks, with an optional gentle pulse.
- Independent number and bar positions, adjustable font size, overall size and opacity.
- Visible only while playing a Sister Novitiate with God Emperor's Beacon equipped and its buff present.
- Hidden in the Mourningstar, on other classes and when the talent is unequipped.
- English and Simplified Chinese settings; other game languages fall back to English.
- No background panel, talent title, decorative top bar or preview mode.

This mod reads the local player's buff data. It does not change talents, stacks or gameplay.

## Installation

Requires **Darktide Mod Loader** and **Darktide Mod Framework** to be installed and working.

1. Download `Sister-God-Emperors-Beacon-HUD-1.3.2.zip` from [Releases](https://github.com/Mai-icy/Sister-God-Emperors-Beacon-HUD/releases).
2. Extract the `SisterStackHUD` folder into your game's `mods` directory.
3. Add `SisterStackHUD` on its own line in `mods/mod_load_order.txt`, after `dmf`.
4. Restart the game and open **Mod Options > Sister - God Emperor's Beacon HUD**.

The internal folder and load-order name is **SisterStackHUD**. Keep this name when installing or upgrading. Existing position and size settings are preserved.

Use the release ZIP for installation. GitHub's automatically generated source archives have a different top-level folder name.

## Settings

The default overall offset is **X: 0, Y: 81**, below screen center. The default font size is **28** and overall size is **100%**; overall size can be adjusted from **25% to 250%**.

Number and bar offsets can be adjusted independently. These offsets are added to the overall position and do not grow with the mod's size setting. Game HUD scaling still applies.

Zero-stack display, the segment bar and the full-stack pulse can each be toggled. To adjust the display, enter a mission or the Psykhanium with the talent equipped; it stays hidden in the hub.

## Version 1.3.2

Fixed the HUD staying hidden with God Emperor's Beacon equipped. The game stores selected talents as tables containing a `tier` field; the previous eligibility check only accepted numbers or booleans. Regression checks now use the game's actual talent parser and Beacon tree node.

### Version 1.3.1

Removed the background panel, its opacity setting and the full-stack preview feature. Legacy background and preview settings are ignored; the counter always shows actual stacks.

## Validation and reporting issues

LuaJIT syntax and isolated HUD/buff checks passed, including stack resets, class/talent changes, hub hiding, localization formatting and size/position changes. See [validation.txt](validation.txt).

Version 1.3.2 fixes the talent-detection bug reported by the author and passes the updated regression checks. The author's in-game screenshots confirm the Psykhanium display at 17 / 25 and 25 / 25 stacks, matching the native buff counter and showing gold highlighting at full stacks. If reporting a problem, include the mod version, game version, selected talent and relevant error text. Remove personal information from logs before sharing.

## Credits and license

Maintained by **Mai-icy**, developed with OpenAI Codex. The mod code was generated with AI assistance.

The scaffold and development guidance came from [deluxghost/darktide-skills](https://github.com/deluxghost/darktide-skills). The English talent name follows the [official talent overview](https://playdarktide.com/news/feature-highlight-sisters-novitiate-talents-and-acts-of-faith).

Licensed under [MIT](LICENSE). The original scaffold license is preserved in [THIRD_PARTY_NOTICES.txt](THIRD_PARTY_NOTICES.txt). This repository contains no extracted game scripts or assets and is not affiliated with Fatshark or Games Workshop.
