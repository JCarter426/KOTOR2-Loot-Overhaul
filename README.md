# Summary

|||
| -------- | ---------------------------------------------------------- |
| Title:   | JC's Loot Overhaul for K2                                  |
| Version: | 1.0.0                                                      |
| Game:    | Star Wars: Knights of the Old Republic II - The Sith Lords |
| Author:  | JCarter426                                                 |


This mod completely rewrites the game's random loot code, with the goal of improving balance and immersion. Changes include but are not limited to:

- Fixing bugs which prevented items from spawning correctly
- Improving the variety of random items, making it less likely for many copies of the same item to spawn
- Ensuring multiple copies of unique items do not spawn at all
- Preventing items from randomly spawning where they would interfere with the intended game design
- Restoring cut items

See the attached document (containing spoilers) for a full list of changes.


# Installation

You must start a new game to use this mod.

1. Extract files from the downloaded archive.
2. Run INSTALL.exe.
3. Select which option you want to install:
   - Standard Installation
   - Bronze Installation (Use this option if using TSLRCM or another mod which restores the bronze lightsaber color) 
4. Click "Install Mod" and select your game directory.


# Uninstallation

Due to the scope of this mod's changes, reinstalling the game is recommended.


## Compatibility

This mod is compatible with TSLRCM.

This mod is compatible with the KotOR 2 Community Patch.

Mods containing scripts compiled with the original `k_inc_treas_k2` code will have all of the original loot behavior, including the possibility of spawning duplicate unique items. Mods scripts should be compiled with this mod's `k_inc_treas_k2` code for compatibility. It is not necessary to include the rest of this mod's changes.

Mods may add new unique item drops using two methods:

1. Add a placeable with template `loot_zon_unique` to the module's placeable list and add your own `loot_zon_unique.ncs` script to the module. (Do install the script to override or another global location, as it will shadow every other area's.) See all of the `*loot_zon_unique` scripts for examples.
2. Create a script which stocks a merchant's inventory. See the scripts `301a_stock_geeda`, `301a_stock_oondar`, `403a_stock_kex`, `501a_stock_margar`, and `605a_stock_daraala` for examples.

The rest of this mod's changes are required in this case.


# Credits

|||
| ----------------- | ------------------------------- |
| KOTOR Tool        | Fred Tetra                      |
| TSLPatcher        | stoffe & Fair Strides           |
| DeNCS             | JdNoa & Dashus                  |
| ERFEdit           | stoffe & Fair Strides           |
| K-GFF             | tk102                           |
| NWNSSCOMP         | Torlack, stoffe, & tk102        |
| TalkEd            | stoffe                          |
| xoreos tools      | xoreos team https://xoreos.org/ |
| Quality Assurance | Sniggles                        |


# License

[![CC BY-NC 4.0][cc-by-nc-shield]][cc-by-nc]

This work is licensed under a [Creative Commons Attribution-NonCommercial 4.0 International License][cc-by-nc].

[![CC BY-NC 4.0][cc-by-nc-image]][cc-by-nc]

[cc-by-nc]: https://creativecommons.org/licenses/by-nc/4.0/
[cc-by-nc-image]: https://licensebuttons.net/l/by-nc/4.0/88x31.png
[cc-by-nc-shield]: https://img.shields.io/badge/License-CC%20BY--NC%204.0-lightgrey.svg


# Donations

If you enjoy my mods and would like to show your support in a monetary manner, you may do so via PayPal at https://www.paypal.me/carterunited or by using the button below.

[![](https://www.paypalobjects.com/en_US/i/btn/btn_donateCC_LG.gif)](https://www.paypal.com/ncp/payment/HCYNEA8JVJD2Y)
