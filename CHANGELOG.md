# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

## [2.0.0] - 2026-12-20

### Added

- Optics on a Picatinny rail along the feed cover that ride the cover open when you reload: Reflex Sight, 2.5x Short Scope and Short Recon Scope, and 8x Long Scope, Long Night Vision Scope and Long Recon Scope
- KL-E-O in Goodneighbor sells one Helios Experimental Machine Gun from level 30
- An optional See-Through Scopes patch that adds a combat scope you look through beside each magnified scope, with STS's customisable reticles
- An optional Complex Sorter patch that gives the gun its own icon in FallUI Item Sorter

### Changed

- The main file, the Vanilla Replacer and both Tactical Reload patches are now one installer, which picks the version and the patches from the mods you have active
- The Helios Laser Barrel is now the dark gunmetal of the rest of the gun, with copper pipes, grime streaks and a heat-tinted muzzle
- The Helios belt holds caseless rounds in fusion cell colours, and a fusion cell cap sits in the back of its drum
- The Helios is worth 3000 caps before mods, up from 250, to sit among the dearest legendary weapons
- The Helios shows the legendary star and can't be scrapped at a workbench
- The Helios fires with the automatic laser rifle's sound instead of the Gatling Laser's, without the motor whine

### Fixed

- The Helios's firing sound cut off when you stopped shooting; it now trails off like the other guns

## [1.1.0] - 2026-12-18

### Added

- The Helios Experimental Machine Gun, a unique variant with its own Laser Barrel, Laser Receiver and Experimental Drum; nothing places it in the world yet
- Glow Sights
- An optional Tactical Reload patch for both the Munitions and Vanilla Replacer versions, which skips the charging handle when there is still a round in the chamber

### Changed

- Meshes, materials, textures, sounds and animations moved to their own `AtomicArsenal\HMG` folders, out of the paths MG42 and MG34 uses
- The barrels pick the animation set: Vented and Helios add `AnimsHMG_ThickBarrel`, Standard and Heavy add `AnimsHMG_ThinBarrel`
- The gun counts as an automatic weapon and fires long bursts in VATS
- Sound files and sound records renamed to `WPN_HMG_*`, and the ammo injection quest to `AA_HMG_AmmoLLinject`
- Texture paths in the meshes are relative, like vanilla's
- Both archives are version 1, so old-gen no longer needs Backported Archive2 Support System

### Removed

- Files from the original mod that the gun never used, such as the pasta gun parts and the stickers
- A workshop turret record that nothing used
- Two load screen records that never showed in game, and their mesh
- An unused copy of the animation race record

### Fixed

- The receiver, vented barrel, bipod and muzzles going invisible when holstered with Classic Holstered Weapons
- The belt still showing rounds through a reload from empty: a full reload now hides them until the new drum goes in
- Power armor in third person holding, firing and reloading the gun with the Tommy gun's animations and sounds, now the gun's own animations fitted to power armor
- The Standard and Heavy barrels never got the animations made for their thinner barrel jacket, which hold it a little higher

## [1.0.2] - 2026-07-09

### Fixed

- Leveled list injection onto Gunners and vendors
- The missing heavy weapon keyword

## [1.0.1] - 2026-07-08

### Added

- A Vanilla Replacer plugin for players without Munitions

### Removed

- Unused textures

## [1.0.0] - 2026-07-08

First release.

[Unreleased]: https://github.com/aspctt/fo4-aa-heavy-machine-gun/compare/2.0.0...HEAD
[2.0.0]: https://github.com/aspctt/fo4-aa-heavy-machine-gun/compare/1.1.0...2.0.0
[1.1.0]: https://github.com/aspctt/fo4-aa-heavy-machine-gun/releases/tag/1.1.0
