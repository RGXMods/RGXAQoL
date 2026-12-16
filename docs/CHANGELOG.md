# RGX | Automations

## 2.1.31

- Published to Wago Addons alongside CurseForge and GitHub Releases.

## 2.1.30

- Use the same square RGX artwork in the AddOns list and the settings header, and group Automations with the other RGX addons.
- Use the shared release publisher so public release titles display a single separator.

## 2.1.29

- Added the 29 missing user-facing option and message keys to all 11 locale blocks, with native text and preserved colour codes.
- Locale coverage is now 140 keys per locale with full parity.

## 2.1.28

Needs RGX-Framework 2.19.0.

- All 11 non-English WoW locales now ship complete, genuine native-script text: Simplified and Traditional Chinese, Russian, Korean, German, Latin American and European Spanish, French, Italian, Brazilian and European Portuguese.
- Repaired every accent destroyed during the 2.0 encoding loss (321 replacement characters) and re-authored the blocks whose values had been reduced to question marks.
- Added the missing Italian block entries and the new `ptPT` (European Portuguese) block.
- Added `tests/Locale.test.lua`: 11 locales x 111 entries, identical key sets, no replacement characters and no question-mark-destroyed values.

## 2.1.27

Needs RGX-Framework 2.19.0.

- Restored automatic quest acceptance on Forever when NPC identity is restricted: quest and gossip handlers never split, compare or stringify a secret GUID.
- The quest auto-complete path uses `C_QuestLog.GetInfo(index).isAutoComplete` on Forever, with the legacy quest-log functions as fallback.
- NPC debug commands print a restricted-identity message instead of erroring, and the spirit-healer/resurrection comparisons fail safe.
- Repeatable accepted and turned-in quests stay manual while NPC identity is unavailable; curated consequential NPC blocks still apply on clients that expose identity.
- Added handler-level secret-GUID regressions for `QUEST_DETAIL`, `GOSSIP_SHOW`, missing framework predicates, and Forever auto-complete.

## 2.1.26

- The spirit healer automation completes the whole visit: it picks the spirit healer's single gossip choice, then accepts the resurrection and its second resurrection-sickness confirmation. Hold Shift to cancel; other NPCs and menus with several choices stay manual.
- New in the Questing card: **Accept escort quests** (off by default) also accepts escort quests, which were always skipped before. It needs **Accept available quests**, and the override key still pauses it.
- Quest automation starts reliably after login and after the Questing card is switched back on.
- Settings are saved the moment you change them, not only when you log out.
- The settings page is one page of cards: Minimap, Questing and Vendors on the left, Chat and Party and death on the right.
- New in the Party and death card: **Accept spirit healer resurrection**. The spirit healer's resurrection prompt is accepted automatically, including the second "are you sure" prompt that comes with resurrection sickness (hold shift to cancel). Off by default.
- New in the Party and death card: **Release in the open world**. Releases your spirit automatically when you die outside instances; never in dungeons or raids, never when a soulstone or other self-resurrection is available or a resurrection is on offer, never for hardcore deaths, and shift cancels it. Off by default. "Release in PvP" still covers battlegrounds.
- Automatic release waits until the release button is usable (while falling, or under an effect that holds releases) instead of trying too early.
- The options follow the RGX-Framework theme override (beta, off by default) live: the framework's colour and style apply as soon as they change, without a reload. With the override off AQoL looks as before. Requires RGX-Framework 2.19.0.

## 2.1.25

Needs RGX-Framework 2.18.0.

- The options panel follows the framework interface style while "Apply the framework theme to addons" is on (it always used Material Round before). The brand colours stay AQoL's own.
- The Minimap card no longer has a header switch. "Show minimap button" is a tick box inside the card, like the other options.

## 2.1.24

Needs RGX-Framework 2.18.0.

- Fixed the gossip automation failing on every gossip window ("bad argument #1 to tContains"): the list of NPCs it skips was declared after the handler that reads it.
- The options page is five cards: Chat, Vendors, Minimap, Questing and Party and death. Each card has a switch in its header that turns the whole card on or off, and the options inside are tick boxes.
- The Vendors and Party and death switches gate their features (selling, repairing, summon, resurrection, release); the Questing switch also gates gossip automation. Chat, the welcome message and the sale and repair summaries are in the Chat card.

## 2.1.23

- The options cards and controls are drawn in the RGX Material Round style. The page is built when the panel first opens, after the style scope had ended, so it was falling back to the default look. Needs RGX-Framework 2.17.7.

## 2.1.22

- Quest and gossip automation works on RGX Forever again. It called `IsQuestComplete`, which Forever does not have, for every in-progress quest an NPC listed; that raised an error and stopped quest automation at any such NPC. It now uses `C_QuestLog.IsComplete`.
- The quest-autocomplete path no longer calls missing quest-log functions.
- The Release delay slider now takes effect. It changed the setting shown on the page but never the value the PvP release automation reads.

## 2.1.21

- The page now starts right under the panel header: the empty strip left by the hidden tab row is gone. Needs RGX-Framework 2.17.4; an older framework keeps the strip.

## 2.1.20

- The options appear on the Settings page again. 2.1.13 to 2.1.19 used the framework's tab-less page form, which came up empty there; the page is now built the way the other RGX mods build theirs (a single tab, with its button hidden).

## 2.1.19

- The [AQoL] chat prefix uses the addon's primary brand colour instead of the default green.
- The options page lays itself out again shortly after it is built, in case the client had not sized it yet.
- `/qol panel` prints whether the panel was built, its size and whether the framework's standard card is present, to diagnose an empty options page.

## 2.1.18

- The login message is the two-line RGX format: "Loaded successfully. Type /qol help for commands." then "Version: vX.Y.Z", each under the icon and [AQoL] prefix. The version line was missing before.

## 2.1.17

- A card that fails to build is reported in chat ("Options: ... failed to build") and skipped, so the rest of the page still shows instead of coming up empty.
- If options or the chat prefix look wrong, update RGX-Framework to 2.17.3 or newer; the Addons-menu and login switches and the `[AQoL]` chat prefix need it.

## 2.1.16

- The options page and chat prefix work on an older RGX-Framework. With a framework before 2.17.3 the General card was missing and the page came up empty; it is now built from the same switches in the addon, and chat lines keep the icon and [AQoL] prefix. Updating RGX-Framework to 2.17.3 is still recommended.

## 2.1.15

- The welcome message prints on every login. It only printed the very first time the addon ran, so it never appeared again.
- The General card has three switches on the single page: Show minimap button, Show chat messages and Show welcome message.
- Chat lines keep the RGX | AQoL icon and [AQoL] prefix. The addon still loads, with plain chat, on an older RGX-Framework.

## 2.1.14

- The panel header reads "RGX Mods" and "by DonnieDice", the same as the other RGX addons.

## 2.1.13

- The options are a single page with no tab row, so the four cards use the whole panel.
- The override key is one compact button that cycles Shift, Alt, Ctrl and Cmd. The dropdown in 2.1.12 was too tall and broke the page layout.

## 2.1.12

- All four cards (General, Vendors, Questing, Party and death) fit on one page in two columns; there are no tabs.
- The override key is a dropdown (Shift, Alt, Ctrl, Cmd) instead of a 1 to 4 slider with a legend.
- The General card has two switches, minimap button and chat messages: the Addons-menu entry is always on and the loaded message is always shown, so they are no longer options. Needs RGX-Framework 2.17.3.
- The icon is the RGX-Framework brand icon everywhere: the Addons list, the panel header and the minimap button. AQoL ships no icon file of its own.

## 2.1.11

- New minimap and panel icon: a solid RGX red disc with a white plus and a light ring. The thin red ring in 2.1.10 read as black against the dark minimap button.
- The repository is now named RGXAQoL (the addon folder stays RGXQoL, so settings carry over).

## 2.1.10

- The options follow the RGX standard layout: General is the first tab and Automation the second, each a single column of full-width cards (Questing, Party and death, Vendors), the same as RGX Professions.
- Removed the description lines under the card titles so the options start right under the header and fit the cards.
- Chat lines use the standard RGX prefix, the AQoL icon then [AQoL]. The prefix is built in, so there is no prefix box. Chat output and login message switches remain. Needs RGX-Framework 2.17.2.

## 2.1.9

- The options are two tabs: Automation (questing, vendors, party and death) and General. Nothing is automation on the General tab any more.
- The General tab is the framework's standard options card: minimap icon, Addons-menu entry, chat output, login message and chat prefix, the same on every RGX mod. Needs RGX-Framework 2.17.0.
- Switch labels and sliders no longer run into their ON/OFF text or values.
- Chat uses the shared prefix and respects the chat-output and login-message switches.
- AQoL has its own icon (RGX red ring with a plus) in the Addons list, panel and minimap button.
- Removed the "Use English language" setting and the reload button; the client language is always used.

## 2.1.8

- The minimap button and `/qol` open the options panel again. Both called a variable that was declared further down the file, so the click did nothing.
- The panel uses the RGX look: the RGX red ring with a light grey accent in the Material Round style, instead of pink.
- The minimap tooltip, the Addons menu entry and the first-run message read "RGX | AQoL".

## 2.1.7

- The options panel is now two tabs, Automation and Utilities, each a two-column card grid.
- AQoL targets WoW Forever only.
- Packaging: published to GitHub, CurseForge, Wago and WoWInterface from one tagged release.
- Removed third-party attribution text from the addon metadata and the project pages.
- Project pages now describe the addon as built in-house.
