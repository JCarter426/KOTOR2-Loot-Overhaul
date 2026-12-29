# Loot Overhaul Details

This document goes into more detail about Loot Overhaul's changes. Spoiler warning: This document describes this mod's changes for the entire game from start to finish. If you have not played the game, or if you would like to be surprised, you should not be reading this.

## List of Changes

## Bug Fixes & General Enhancements
- Most random number rolls have been replaced with a new dice mechanic. The roll is still skewed based on the player's level, but it should now result in a wider variety of items.
- Each type of item has been given a custom script function. The specifics vary, tailored to each item type, but generally they adjust the probabilities to distribute items more logically (e.g. standard lightsabers are more common than double-bladed lightsabers) and replace items with higher-quality ones when they are available (e.g. the Watchman Blaster is replaced by the Elite Watchman Blaster if the player's level is high enough).
- When rolling a rare item, it was possible to roll *too* high and receive no item at all.
- It was possible to collect multiple copies of what ought to be unique items (e.g. Exar Kun's Light Battle Suit and Circlet of Saresh). The random loot system will now keep track of which items you've found and won't give duplicates of unique items.
- Many robes were left out of random loot. It was not possible to roll any higher than 15, so it was nearly impossible to find most of the higher-quality robes anywhere in the game.
- Some NPCs would not drop a lightsaber if killed after the player had already constructed a lightsaber.
- Implant tier is now determined by level rather than the player's Constitution score. Unfortunately, the value available in game scripts is the *modified* score (including bonuses from items and powers) rather than the base score which is used to determine whether an implant can be equipped.
- Strength Gauntlets have been restored. Previously there was no 3rd glove variation, so random loot would give nothing in its place.
- The Heavy Mining Laser, Vibrocutter, and Guidon Beacon have been restored via random loot.
- The Baran Do Advisor Robes have been restored via random loot.
- The Vao Armband has been restored via random loot.
- It was only possible to receive 5 out of 11 of Mira's rockets through random loot.
- Droid utilities were missing from random loot. The item prefix was incorrect, so it would give no item when they were rolled.
- It was not possible to receive Battle Stimulants through random loot.
- Random loot would only give Security Tunnelers and never the higher-quality Security Spike Tunnelers. There is now a chance of receiving them at higher levels.
- It is no longer possible to receive Clothing (a_robe_01) through random loot. When rolled, it is replaced with a robe item that has actual value.
- Light armor has been removed from Jedi loot and replaced with power crystals.
- The availability of certain items has been adjusted to remove some loopholes and present a more consistent experience. Some checks for player level used fixed values, and some checks used the name of the current area. Most of these have been replaced with checks for specific game milestones.
- Some merchants could contain duplicates of items erroneously.

## Environmental Enhancements

- It is no longer possible to find blasters on Peragus through random loot, what with the ban on them. All weapons there have been replaced a selection of Peragus-specific items (Mining Laser, Advanced Mining Laser, and the restored Heavy Mining Laser, Vibrocutter, and Guidon Beacon, as well as other melee weapons).
- Peragus items have had their stats unified across all areas. They will also now stack in the inventory menu.
- It is no longer possible to find a Breath Mask on Peragus via random loot. There is one placed in the Peragus dormitories manually, so it didn't make sense with the design.
- It is no longer possible to find any stealth field generators on Peragus via random loot. There is one placed in the Peragus administration level manually, so it didn't make sense with the design.
- It is no longer possible to find robes on Peragus through random loot.
- On Peragus, the probability of receiving blaster or melee upgrades has been reduced, and armor overlays have been eliminated, to reflect the availability of items which can utilize these upgrades. In their place, the probability of equipment items has been increased and Peragus weapons have been added.
- There is now a higher chance of finding armor items in the Peragus dormitories and on the Harbinger to offset the inability to roll for armor earlier on Peragus.
- It is no longer possible to find a Reflex Package on Peragus through random loot. There is one placed on Peragus manually, and the player has no party members who could use another one. When rolled, it will be replaced by another implant.
- Components and Chemicals have been removed from random loot found late in the game, as there are few workbenches and lab stations available at that point. Stimulants are no longer excluded.
- The color of the lightsaber found on Vash is now randomized like other lightsaber drops. Previously, it was always green.

## Unique Items

In order to improve immersion, unique items have been removed from random loot and are now placed in the game by a separate system which provides more control over where and when unique items may drop. Most importantly, duplicates of unique items no longer can be found, because the new system keeps track of which items have dropped already.

There is now a fixed set of opportunities to receive unique items. As in the original game, there is a variety of ways to acquire them: some are sold by merchants, some are dropped by enemies, and are found in containers. There is also still an element of randomness: which items drop in which areas, and even where in the area the item may be found, is randomly determined and will change with each playthrough.

### Categories

Unique items are divided into thematic categories. These categories determine which items may drop in which areas of the game. Some items belong to more than one category.

- Jedi Robes
	- Arca Jeth's Robe
	- Sylvar's Robe
	- Jolee's Robe
	- Thon's Robe
	- Nomi's Robe
- Sith Robes
	- Aleema Keto's Robe
	- Darth Malak's Armor
	- Crado's Robe
- Jedi Gear
	- Qel-Droma Belt
	- Circlet of Saresh
	- Bindo's Band
	- Solari Crystal
- Sith Gear
	- Ulic Qel-Droma's Mesh Suit
	- Exar Kun's Light Battle Suit
	- Qel-Droma Belt
	- Freedon Nadd's Blaster
- Hero Gear
	- Onasi Blaster
	- Freyyr's Warblade
	- Vao Armband
- Underworld Gear
	- Jamoh Hogra's Battle Armor
	- Ossluk's Gloves
	- Vao Armband

### Placement

There are 25 opportunities for unique item drops. With completionist play, you can expect to receive about 15. It is possible but unlikely to receive all unique items in a single game.

In most cases, unique items will begin dropping when the player reaches level 15. Once 10 unique items have dropped, there will be a 1-in-3 chance that a unique item will drop for any subsequent oppportunity. A drop counts as a drop once the item is spawned into the game world, whether or not the player finds the item. Unique items sold by merchants are always guaranteed drops, with no minimum player level.

When the player's level is too low, or in the event that the player already has all of the unique items for a given opportunity, a rare item will drop instead. A rare item drop is rolled at a higher level than normal.

Unique item drop opportunities may be found at the following locations.

- 221TEL: Citadel Station - Suburban
	- Sith Robes or Sith Gear - dropped by enemies
- 222TEL: Citadel Station - Entertainment Module 081
	- Sith Gear or Underworld Gear - dropped by enemies
- 301NAR: Nar Shaddaa - Refugee Landing Pad
	- Jedi Robes - sold by Geeda after the New Trade Routes quest is completed
	- Hero Gear - sold by Oondar
	- Underworld Gear - sold by Ooondar
- 305NAR: Nar Shadaa - Jekk'Jekk Tarr Tunnels
	- Jedi Gear, Sith Gear, Hero Gear, or Underworld Gear - found in containers
- 351NAR: Nar Shaddaa - Goto's Yacht
	- Jedi Robes, Sith Robes, Jedi Gear, or Sith Gear - found in containers
- 403DXN: Dxun - Mandalorian Ruins
	- Any - sold by Kex
	- Any - found in containers
- 404DXN: Dxun - Mandalorian Cache
	- Sith Gear or Underworld Gear - found in containers
- 410DXN: Dxun - Jungle Tomb
	- Sith Robes, Jedi Gear, or Sith Gear - found in containers
- 411DXN: Dxun - Sith Tomb
	- Sith Robes, Jedi Gear, or Sith Gear - dropped by enemies
- 501OND: Onderon - Iziz Spaceport
	- Hero Gear or Underworld Gear - sold by Margar
- 506OND: Onderon - Royal Palace
	- Jedi Robes or Jedi Gear - found in the puzzle box
	- Sith Robes or Sith Gear - found in the puzzle box
- 605DAN: Dantooine - Enclave Courtyard
	- Jedi Robes - sold by Daraala
- 610DAN: Dantooine - Enclave Sublevel
	- Jedi Robes - found in containers
	- Jedi Gear - found in containers
- 701KOR: Korriban - Valley of the Dark Lords
	- Sith Robes - looted from corpses
- 702KOR: Korriban - Sith Academy
	- Jedi Robes or Jedi Gear - found on Master Vash
- 710KOR: Korriban - Shyrack Cave
	- Jedi Gear, Sith Gear, or Underworld Gear - found in containers or looted from corpses
- 711KOR: Secret Tomb
	- Jedi Robes or Jedi Gear - found on the Jedi Nebelish
- 851NIH: Ravager - Command Deck
	- Sith Robes or Sith Gear - found in containers
- 905MAL: Trayus Crescent
	- Jedi Robes, Sith Robes, Jedi Gear, or Sith Gear - dropped by Sith enemies
	- Jedi Robes, Sith Robes, Jedi Gear, or Sith Gear - dropped by Dark Jedi Apprentice enemies

### Substitue Items

Most unique items have had their place in the random loot substituted with another item. For example, any roll which would drop Freedon Nadd's Blaster before will instead drop a Sith Assassin Pistol. The substitutes use a mix of restored items from KOTOR 1 and original content. The KOTOR 1 items' stats have been adjusted to better fit in KOTOR 2, but they are very similar to the original items. The new items reference established lore from the Expanded Universe, including characters and organizations with strong ties to the Old Republic era.

Some of the substitute items utilize art unused art assets.

The substitute items are listed below.

- KOTOR 1 Items
	- Baragwin Shadow Armor
	- Arkanian Bond Armor
	- Heavy Exoskeleton
	- Arkanian Pistol
	- Sith Assassin Pistol
	- Krath Double Sword
- New Items
	- Fallanassi Belt
	- Null Gauntlets
	- Warden's Sensory Visor
	- Tundan Circlet

For Jedi robes and the Solari crystal, there are no substitute items and instead an existing item is rolled. One of the highest-quality non-unique items is selected.