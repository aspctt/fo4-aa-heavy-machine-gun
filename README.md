# <p align=center style="text-align: center;"> The Heavy Machine Gun </p>

<p align="center" style="text-align: center;">
	<img alt="Version" src="https://img.shields.io/badge/Version-1.1.0-orange">
	<img alt="Available for" src="https://img.shields.io/badge/Available_for-Old--Gen_|_Next--Gen_|_Anniversary-blue">
	<img alt="License" src="https://img.shields.io/badge/License-All_rights_reserved-red">
</p>

<p align="center" style="text-align: center;">
	<a href="https://www.nexusmods.com/fallout4/mods/106777"><img src="https://cdn.jsdelivr.net/npm/@intergrav/devins-badges@3/assets/compact-minimal/available/nexusmods_vector.svg" alt="Available on Nexus Mods"></a>
	<a href="https://github.com/aspctt/fo4-aa-heavy-machine-gun"><img src="https://cdn.jsdelivr.net/npm/@intergrav/devins-badges@3/assets/compact-minimal/available/github_vector.svg" alt="Available on GitHub"></a>
</p>

<p align="center" style="text-align: center;">
	<img alt="The Heavy Machine Gun standing on its bipod on a cracked road in the Commonwealth" src="docs/img/readme.webp">
</p>

## Description

The Heavy Machine Gun is a lore-friendly take on wardaddy755's German WWII machine guns for Fallout 4, and the first release of Atomic Arsenal. It fires 7.92mm from Munitions, better known as 8mm Mauser, and starts showing up in Gunner hands and gun shops once you reach level 30.

## Features

* **wardaddy755's model and animations** from [MG42 and MG34](https://www.nexusmods.com/fallout4/mods/38066), in first person, third person and power armor.
* **Chambered in 7.92mm** from [Munitions](https://www.nexusmods.com/fallout4/mods/66051). Players without Munitions can use the Vanilla Replacer plugin on Nexus.
* **Leveled list injection by script**: from level 30 the gun joins the Gunner automatic and high level weapon lists and the general store and gun specialty vendor lists, without editing any vanilla list.
* **Weapon mods**: standard, vented and heavy barrels, a muzzle brake and compensator, half and full drums, a bipod that folds, unfolds or comes off, and five receivers from standard to hardened piercing.
* **Rebalanced** from the original mod.
* **A light plugin**: the ESP is flagged as ESL, so it takes no load order slot.

## Requirements

* Fallout 4 on old-gen (1.10.163), Next-Gen or Anniversary, with no DLC needed.
* [Munitions - Ammo Expansion Project](https://www.nexusmods.com/fallout4/mods/66051), unless you use the Vanilla Replacer.
* [Tactical Reload](https://www.nexusmods.com/fallout4/mods/49444) 1.1, only for the optional Tactical Reload patch.

## Installation

Install the Munitions file from [Nexus Mods](https://www.nexusmods.com/fallout4/mods/106777?tab=files) with a mod manager and enable `AA-HeavyMachineGun.esp`. Without Munitions, install the Vanilla Replacer as well and let it overwrite the main file's plugin.

For Tactical Reload, install the Tactical Reload Patch file and enable `AA-HeavyMachineGun-TacticalReload.esp`. With the Vanilla Replacer, install the patch's Vanilla Replacer file over it too. If you use See-Through Scopes, turn on its Tactical Reload patch on the Patches page of its settings holotape, or no tactical reload plays for any gun.

The gun goes into the leveled lists the first time you load a save with the mod enabled, and the game tells you so with "Leveled list injection complete: Heavy Machine Gun".

## Compatibility

Leveled list mods need no patch, since the script adds the gun to the lists in your save instead of the plugin editing them.

[Classic Holstered Weapons](https://www.nexusmods.com/fallout4/mods/46101) is compatible. The gun has the heavy gun keyword, so if it does not show on your back, turn on `IsBigGunsDisplayed` in the CHW config.

## Working From Source

The `Mod` folder holds the plugin and every loose file, laid out like the game's `Data` folder. Copy its contents into `Data`, or link the folder into Mod Organizer 2 as a mod, to play the current state. A release packs the loose files into `AA-HeavyMachineGun - Main.ba2` with Archive2 from the Creation Kit and the textures into `AA-HeavyMachineGun - Textures.ba2` with [Cathedral Assets Optimizer](https://www.nexusmods.com/skyrimspecialedition/mods/23316), then zips them with the plugin. Both archives should be version 1, the old-gen format, which every game version reads without Backported Archive2 Support System.

`Vanilla Replacer` holds the plugin for players without Munitions, laid out the same way. It is the main plugin with Munitions dropped as a master: the gun takes .308 and its NPC ammo list is the vanilla .308 one, and the quest that hooks into Munitions' ammo injection is left out. It keeps the main plugin's file name so it overwrites it and the archives still load, which is why it cannot sit in `Mod`. Rebuild it whenever the main plugin changes.

`Tactical Reload Patch` is the optional patch for [Tactical Reload](https://www.nexusmods.com/fallout4/mods/49444) 1.1, also laid out like `Data`. It holds `WPNReloadReserve.hkx` for the ThickBarrel and ThinBarrel animation sets, the normal first person reload with the charging handle pull cut from the start and the right hand kept on the grip until it would have returned there, and `AA-HeavyMachineGun-TacticalReload.esp`. That light plugin gives both guns Tactical Reload's `AnimsReloadReserve` keyword and adds the vanilla first person `Pistol` folder to the two subgraph races, which Tactical Reload's author says some non-pistol weapons need before the reserve reload plays at all. Tactical Reload only changes first person behaviors, power armor included, so third person keeps the full reload like every other weapon. The full reload hides the belt's rounds until the new drum goes in, which fits an empty gun; with the patch it only plays on an empty gun in first person, while without it, or in third person, every reload hides them.

Overriding the guns brings their ammo along, so that plugin is built against the Munitions version. `Tactical Reload Patch - Vanilla Replacer` holds the same plugin built against the Vanilla Replacer, under the same name so it overwrites the first one. Rebuild both whenever the main plugin's guns or races change.

`Mod` matches the latest release, 1.1.0, and the [changelog](./CHANGELOG.md) lists anything newer under Unreleased.

## Licensing

The plugin and the rest of my work here are all rights reserved, on the same terms as the [Nexus page](https://www.nexusmods.com/fallout4/mods/106777). See [LICENSE](./LICENSE).

* You are free to:
	- Use : download the mod and play it in your own game.
* Under the following terms:
	- No uploads : do not upload it, or any part of it, to other sites.
	- Ask first : get my permission before modifying it, using its assets, making a fork or parallel version, or modifying it with generative AI.
	- No conversions : do not convert it to work on other games.
	- No money : do not use its assets in mods that are sold or that earn Donation Points.

The model, textures, animations and sounds belong to Rico Navaro and wardaddy755 and are used under the permissions of [MG42 and MG34](https://www.nexusmods.com/fallout4/mods/38066). The leveled list script belongs to DankRafft. Both stay under their authors' own terms; see [NOTICE](./NOTICE).

## Credits

### Core Team

* aspctt: plugin, balance, project lead

### Assets

* Rico Navaro and wardaddy755: model, textures, animations and sounds from [MG42 and MG34](https://www.nexusmods.com/fallout4/mods/38066)

### Dependencies and tools

* Crash and the Munitions team: [Munitions - Ammo Expansion Project](https://www.nexusmods.com/fallout4/mods/66051), whose 7.92mm round and ammo injection script the gun uses
* DankRafft: the leveled list injection script from [Injector Scripts](https://www.nexusmods.com/fallout4/mods/37808), first written by a_blind_man

### Translations

Available on Nexus Mods:

* Party1Noodle: Korean
* NiBlockGames: Russian
* tryname: Simplified Chinese

### Acknowledgements

* Bethesda Game Studios: for Fallout 4 and the Creation Kit.
