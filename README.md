# ⚔️ Legends of Eternia

![Godot](https://img.shields.io/badge/Godot-4.7-478CBF?logo=godotengine&logoColor=white)
![Language](https://img.shields.io/badge/Language-GDScript-478CBF)
![Platforms](https://img.shields.io/badge/Platforms-PC%20%7C%20Android-green)
![Genre](https://img.shields.io/badge/Genre-Action%20Roguelite-orange)

<p align="center">
  <img src="Legends_of_Eternia_Source/assets/game_icon_192.png" alt="Legends of Eternia game icon" width="160">
</p>

**Choose your champion. Master your abilities. Survive the cursed wildwood.**

Legends of Eternia is a 2D top-down fantasy action roguelite developed using Godot and GDScript. Fight increasingly dangerous enemies, discover powerful upgrades, defeat bosses, and unlock new ways to play across multiple runs.

## 🎮 Game Modes

| Mode | Description |
| --- | --- |
| Arcade | Progress through stages by defeating stage bosses. Explore optional mini-boss arenas and guarded chests for additional rewards. |
| Survival | Survive endless waves of increasing difficulty, with elites every 5 waves and bosses every 10 waves. |

## ✨ Key Features

- Seven playable champions with distinct weapons, abilities and ultimates.
- Melee, ranged, elite and boss enemies with telegraphed boss attacks.
- Experience-based leveling and selectable combat upgrades.
- Ultimate abilities unlocked at level 3 and strengthened every three levels.
- Optional mini-boss challenges, guarded chests and traveling weapon merchants.
- Weapon armory, rune progression and inventory systems.
- Persistent coins, unlocks, records and settings across three local player profiles.
- Automatic shooting and manual aiming options.
- Keyboard and mouse controls on PC and touch controls on mobile.
- Background music, combat sound effects and animated character selection background.

## 🧙 Playable Champions

| Champion | Weapon / Playstyle | Ability | Ultimate |
| --- | --- | --- | --- |
| Ranger | Crossbow bolts | Roll and freezing snare | Deadly Barrage |
| Cleric | Holy projectiles | Healing totem | Divine Sanctuary |
| Pyromancer | Explosive fireballs | Fire wall | Inferno |
| Rogue | Piercing daggers | Smoke bomb | Phantom Execution |
| Geomancer | Heavy boulders | Stone pillars | Cataclysm |
| Necromancer | Life-draining bolts | Summon stored souls | Army of the Dead |
| Archmage | Arcane bolts | Meteor and blink | Arcane Singularity |

## 🕹️ Controls

| Action | PC | Mobile |
| --- | --- | --- |
| Movement | WASD / Arrow keys | Left joystick |
| Attack | Auto-shoot or mouse + left click | Auto-shoot or ATK stick |
| Champion skill | Q | Skill button |
| Archmage blink | E | Blink button |
| Ultimate | R | Ultimate button |
| Interact | F | Interact button |
| Inventory | I | No mobile bag button |
| Pause | Esc | Pause button |

Switch between Auto Shoot and Manual Aim in Settings. See the [Player Guide]([Player Guide](Legends_of_Eternia_Source/PLAYER_GUIDE.md)) for more gameplay instructions.

## 🛠️ Technologies Used

- **Game engine:** Godot (project configured for 4.7)
- **Programming language:** GDScript
- **Rendering:** Godot Mobile renderer
- **Game type:** 2D top-down action roguelite
- **Target platforms:** PC and Android
- **Version control:** Git

## 🚀 Getting Started

### Requirements

- Godot 4.7, as specified in `project.godot`.
- A system capable of running Godot's Mobile renderer.

### Run Locally

1. Clone this repository using GitHub's **Code** menu, or download and extract its ZIP archive.
2. Open the Godot Project Manager.
3. Select **Import** and locate `project.godot`.
4. Open the project and allow Godot to import the assets.
5. Press **F5** to launch the game.

### Android Export

An Android export preset is included in `export_presets.cfg`.

1. Install the matching Godot export templates.
2. Configure the Android SDK and Java requirements in Godot.
3. Open **Project → Export** and select the Android preset.
4. Configure signing if required and export the APK.

## 📂 Project Structure

```text
Legends-of-Eternia/
├── assets/              # Game artwork, icons, music and video
├── scenes/
│   └── main.tscn        # Main game scene
├── scripts/
│   └── main.gd          # Gameplay, combat, progression and UI logic
├── .gitattributes
├── .gitignore
├── export_presets.cfg   # Android export configuration
├── icon.svg
├── project.godot        # Godot project configuration
├── PLAYER_GUIDE.md      # Gameplay instructions
└── README.md
```

## 📸 Game Artwork

[main menu]<img width="1917" height="1052" alt="Screenshot 2026-12-15 164426" src="https://github.com/user-attachments/assets/7343c7e4-fc51-413c-a2e8-f0dfe315e984" />
<br><br>
[character selection]<img width="1915" height="1037" alt="Screenshot 2026-12-15 164445" src="https://github.com/user-attachments/assets/bc879b0b-711d-4a81-8fc7-51f7ea76501b" />
<br><br>
[warm up phase]<img width="1917" height="1047" alt="Screenshot 2026-12-15 164505" src="https://github.com/user-attachments/assets/e83ab824-3df7-4380-b3fa-531d13113032" />
<br><br>
[boss fight]<img width="1916" height="1050" alt="Screenshot 2026-12-15 164559" src="https://github.com/user-attachments/assets/993dd5b3-4449-4db9-8ff7-0226a63395e1" />




## 💾 Player Progression

Each of the three local player profiles stores its own permanent coins, champion unlocks, records and aim preferences. Run-specific coins, upgrades and temporary weapons encourage players to experiment with different builds.

## 🤝 Feedback

Bug reports, gameplay feedback and feature suggestions are welcome through GitHub Issues.

## 📄 License & Credits

This is an independently developed game project. No explicit license or third-party asset attribution file is currently included in the source package. Permission to redistribute or reuse the code, music, artwork and other assets should not be assumed.

---

**Legends of Eternia — Every run is a new legend.**
