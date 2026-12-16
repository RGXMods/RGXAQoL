<div align="center">

<img src="https://raw.githubusercontent.com/RGXMods/RGX-Framework/main/media/logo.png" alt="RGX logo" width="144">

# <span style="color:#8B1538">RGX</span> | Automations

### <span style="color:#e67e23">Quality-of-life automation for WoW Forever</span>

[![Release](https://img.shields.io/github/v/release/RGXMods/RGXAQoL?style=for-the-badge&logo=github&color=8B1538)](https://github.com/RGXMods/RGXAQoL/releases)
[![WoW Forever](https://img.shields.io/badge/WoW-Forever-58be81?style=for-the-badge&logo=worldofwarcraft&logoColor=white)](https://worldofwarcraft.blizzard.com/)
[![License](https://img.shields.io/github/license/RGXMods/RGXAQoL?style=for-the-badge&color=2dc26b)](LICENSE)

[![CurseForge](https://img.shields.io/badge/CurseForge-Download-f16436?style=flat-square&logo=curseforge&logoColor=white)](https://www.curseforge.com/wow/addons/rgx-automations)
[![Wago](https://img.shields.io/badge/Wago-Download-b96ad9?style=flat-square)](https://addons.wago.io/addons/rgx-automations)
[![Discord](https://img.shields.io/badge/Discord-RealmGX-5865f2?style=flat-square&logo=discord&logoColor=white)](https://discord.gg/N7kdKAHVVF)

**[Features](#features) | [Installation](#installation) | [Commands](#commands) | [Compatibility](#compatibility) | [Support](#support)**

</div>

---

## <span style="color:#8B1538">What Is Automations?</span>

**RGX | Automations** removes the small, repeated chores from a Forever
session: it accepts quests and turn-ins, automates gossip, sells junk, repairs
gear, and handles the usual summons, resurrections, and death releases — each
behind its own switch.

Formerly released as **AQoL**. The addon folder is still `RGXQoL` and saved
settings remain in `RGXQoLDB`, so existing installs keep their configuration.

## <span style="color:#8B1538">Features</span>

| | Feature | What it provides |
|---|---|---|
| | **Questing** | Accept available and escort quests, turn in completed quests, and automate gossip |
| | **Override key** | Holds automation back — or enables it on demand — with a configurable key |
| | **Vendors** | Sells junk and repairs automatically, with optional chat summaries |
| | **Party and death** | Accepts summons and resurrections, releases in PvP or the open world, and accepts spirit-healer resurrections |
| | **Chat summaries** | Reports sales and repairs in chat when you want the receipts |
| | **Minimap control** | One toggle for the settings page and an optional minimap button |
| | **Immediate saving** | Every change writes to SavedVariables instead of waiting for logout |
| | **Guides coexistence** | Defers quest interactions to an active RGX Guides step instead of double-accepting |

> Escort acceptance is opt-in and still honours the addon's NPC exclusions.
> Consequential NPCs and ambiguous multi-choice menus stay manual.

## <span style="color:#8B1538">Commands</span>

```text
/qol                  # Opens the options panel
/rl                   # Reloads the UI
```

The settings page is hosted in the game's AddOns options; the minimap button
toggles the same page.

## <span style="color:#8B1538">Compatibility and Requirements</span>

- **WoW Forever** — `16001`
- [RGX-Framework](https://github.com/RGXMods/RGX-Framework) is required and must be enabled.
- Retail and the Classic clients are not packaged.

## <span style="color:#8B1538">Installation</span>

1. Install Automations from [CurseForge](https://www.curseforge.com/wow/addons/rgx-automations), [Wago Addons](https://addons.wago.io/addons/rgx-automations), or [GitHub Releases](https://github.com/RGXMods/RGXAQoL/releases).
2. Install the required [RGX-Framework](https://github.com/RGXMods/RGX-Framework) dependency if your addon manager does not resolve it automatically.
3. Copy the folder into `Interface/AddOns` as `RGXQoL` if you install manually.
4. Launch Forever, enable both addons, and type `/qol`.

Existing AQoL installs can keep their folder and saved settings; the display
name changed, not the addon identity.

## <span style="color:#8B1538">Configuration</span>

The page is split into five cards: **Minimap**, **Questing**, **Vendors** on
the left, and **Chat** and **Party and death** on the right. Turning a card
off disables its automations without losing the individual choices inside it.

**Require override key** reverses the chosen key: when enabled, hold the key
to automate; otherwise hold it to pause automation. **Accept spirit healer
resurrection** lives under Party and death and selects the client-localized
Spirit Healer option, including the second sickness confirmation. Hold Shift
to cancel.

When RGX Guides is loaded and owns the current guide step, Automations defers
that interaction to Guides. With Guides absent or inactive, behavior is
unchanged.

## <span style="color:#8B1538">Troubleshooting</span>

- **Nothing is automated** — confirm the card and the specific toggle are both on, and that the override key is not held.
- **A quest was skipped** — the NPC may be excluded as consequential, or an active Guides step owns it.
- **Vendors do not sell or repair** — the option only acts at a merchant that offers those services.
- **Resurrection was not accepted** — ambiguous spirit-healer menus stay manual by design.

## <span style="color:#8B1538">Support</span>

- **Discord:** [RealmGX](https://discord.gg/N7kdKAHVVF)
- **Issues and source:** [GitLab](https://gitlab.dicematrix.cloud/rgxmods/warcraft/RGXAQoL)
- **Development:** [GitLab](https://gitlab.dicematrix.cloud/rgxmods/warcraft/RGXAQoL)

## <span style="color:#8B1538">License</span>

See [`LICENSE`](LICENSE).

---

<div align="center">

**Part of the [RealmGX](https://realmgx.com) community project.**

</div>
