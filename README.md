# Journal: Gear Guide 3.2.3

<div align="center">

![Interface Version](https://img.shields.io/badge/Interface-30300-blue)
![WoW Version](https://img.shields.io/badge/WoW-3.3.5a-orange)
[![Version](https://img.shields.io/badge/Version-3.2.3-green)](https://github.com/EvilTactician/JournalGearGuide)
[![License](https://img.shields.io/badge/License-MIT-yellow)](LICENSE)

**A World of Warcraft 3.3.5a addon that adds a Gear Guide tab to [mod-forever-journal](https://github.com/EvilTactician/wow-mod-forever-journal), for realms
running [mod-individual-progression](https://github.com/Grimfeather/mod-individual-progression).**

</div>

> [!NOTE]
> This addon is now complete for all classes and is split by **Classic** (levels 1 to 60), **The Burning Crusade** (61 to 70)
> and **Wrath of the Lich King** (71 to 80). It accounts for all talent trees and includes suggested meta builds from
> Warcraft Tavern.

If you spot an issue, [please report it](https://github.com/EvilTactician/JournalGearGuide/issues) - but note that I'm not
going into a debate about specific item choices. The addon includes files to change the weights and hand-picked items, so if
you have personal preferences just change those yourself. The existing lists are cross-checked against multiple sources and
will allow players to progress through all content without requiring an external wiki or guide.

It tells you which gear to aim for, so you never have to look it up. For your spec, every slot shows the steps
from what you're wearing to its best in slot:

- **Now**: what you can get now. Where there is one, an easier item comes first (the best of the Easy
  upgrades, else of the Medium ones, when the best you can get is harder), then the best you can get. Every
  upgrade counts, however small: once you have the easier one, the next takes its place, and an item's
  tooltip says when it's an upgrade. When that best is a big ask (a world
  boss, Hard PvP gear, a legendary quest chain or a legendary item), the easier step before it comes first and the big ask gets a
  row of its own after it, so a slot can show four.
- **Next**: the one upgrade that opens next, such as the next raid at your progression stage.
- **BiS**: the slot's best in slot in Classic.

Once you have the best you can get, the slot says **Best you can get now**, and if nothing in Classic beats
what you're wearing, it says **Best in Slot until The Burning Crusade**.

## Screenshots

<img width="1420" height="973" alt="image" src="https://github.com/user-attachments/assets/1a40fc7b-0f1e-47e1-a8c5-20915d91dda8" />
<details>
<summary>Click for more screenshots</summary>
  <img width="1427" height="979" alt="image" src="https://github.com/user-attachments/assets/a871964e-5b18-4f56-b53a-c3596b8015a4" />
  <img width="1581" height="1059" alt="image" src="https://github.com/user-attachments/assets/cf557129-be18-48ae-9e85-bfc6fd89c8e8" />
  <img width="1423" height="983" alt="image" src="https://github.com/user-attachments/assets/f40680aa-5124-4b71-bb3d-6841dbdfbd03" />
  <img width="1425" height="1026" alt="image" src="https://github.com/user-attachments/assets/b435341e-cc83-472b-9fb8-47432c30ca51" />
  <img width="1420" height="975" alt="image" src="https://github.com/user-attachments/assets/3c20fe09-52c8-49a7-9e6b-ea311a980cbf" />
  <img width="497" height="553" alt="image" src="https://github.com/user-attachments/assets/ef740f0f-271e-4468-976c-ffd9b75f73a5" /><img width="500" height="622" alt="image" src="https://github.com/user-attachments/assets/0032941c-8480-4ff3-a9bd-874e6e4c0c20" />

</details>

## Enchants, glyphs and consumables

- **Enchants:** next to what you wear in a slot, a small icon shows the best enchant for it. Its frame is
  **green** when you have it, **yellow** when a better one is there to get, **red** when there's no
  enchant and one is worth putting on, and **grey** when only a locked one beats what you have. Its tooltip
  says what's on it now, the best you can get and exactly how: the enchanter's recipe and where it comes
  from, an arcanum's quest, a reputation and standing, the stage that opens it. When the best needs a raid,
  it also names the best you can get **before raids**, and when the best opens later, the **next** step on
  the way (Lesser Arcanum of Voracity at level 50 before Death's Embrace).
- **Stat caps** count: past the hit cap (and expertise and armor penetration caps), more of that stat is
  worth nothing, so an enchant that gives it loses out. Spell hit from talents counts toward the cap too
  (Suppression, Elemental Precision, Shadow Focus, Arcane Focus), as long as it covers your spec's spells.
  A warrior or paladin tank's defense counts up to 440, where bosses can't land critical strikes on you
  (bears get that from a talent instead).
- **Glyphs:** at the bottom of the list, the three major and three minor glyphs for your spec, best first:
  the best you can use, never the same glyph twice. The ones you have count whichever socket they're in;
  your open sockets go to the best ones first (two of each kind until level 70 and 80). A missing one goes in an
  empty socket, or says which glyph of yours to swap out: one not on the list first, then the weakest one on it,
  which waits for the socket that opens later. A slot you haven't opened yet says **Requires level N** in red.
  Glyphs that need a talent you don't have give way to the next, with a note naming the talent. During
  Classic, Inscription stops at 300, so glyphs that need more open at a later stage.
- **Recommended consumables:** a row of icons at the top: the potions, elixirs, food, poisons and oils for
  your spec. Only what your progression stage has opened shows: before Zul'Gurub, Elixir of Greater Intellect
  and Lesser Mana Oil stand in for Mageblood Elixir and Brilliant Mana Oil, which only its Zandalar sell.
  Hover one for how to get it now (and, for poisons, which hand it goes on). Elixirs say which
  others they don't stack with: one battle and one guardian elixir at a time, and a flask counts as both. If you're an
  engineer, an Engineering icon at the end lists the explosives only engineers can use.
- **Profession gear:** gear only a profession can wear, such as Engineering goggles, only shows when you
  have the profession at the skill it needs, and only when it's clearly better than what you can get
  otherwise: it's often costly and hard to make.

Glyphs and consumables are hand-picked for every Classic class's specs.

- **Talent builds (with DragonUI):** a book icon at the end of the title saves a level 80 talent build for
  your spec to DragonUI's talent builds, named "Gear Guide: …" so you can tell where it came from. There you
  can follow it as a plan; below level 80, spend your points along it as far as they go. The builds come
  from Warcraft Tavern's Wrath guides (written for 3.3.5a) and its talent calculator, a few of them picked by
  hand, and are checked against the realm's own talent trees. Fire mage has two builds for the same gear, each with its own book: Torment the
  Weak and Frostfire Bolt. Clicking again doesn't make a duplicate, but a copy you've renamed or changed is left alone, and
  the next click saves a fresh one. The icon only shows with a DragonUI that lets other addons save builds.

## On your gear list: Roll Need

Anywhere in the game, an item's tooltip says **On your gear list: Roll Need** when it's a clear upgrade
for your spec: in a loot window, a Need or Greed roll, a chat link, a vendor or the auction house. That
includes items the list doesn't show as a step, so a good drop is never missed, and raid tokens (tier
tokens, Head of Onyxia), which also say what to exchange them for. The line doesn't show for items you
own (worn or in your bags), for anything no better than what you have, or before level 55.

**Dungeon set upgrades:** a blue dungeon set piece your class can trade for a better one (Shadowcraft for
Darkmantle, and so on) says **Keep this: upgrades to Darkmantle Belt**, with the quest and what's handed in with
it. It shows for your own class's pieces, worn or not, while the upgrade, or a later one of the same quest chain,
would beat what you wear; not once you have the upgrade, or past level 60. The list takes the chain as open from
the start (mod-individual-progression's `AllowEarlyDungeonSet2 = 1`). On a realm with the module's default, where it
opens at stage 3, type `/gear set2 late` once; `/gear set2 early` goes back.

**Upgrade arrows:** the same items get a green arrow on their icon in the loot window, Need or Greed
rolls, quest rewards and choices, and at vendors. In your bags and bank (DragonUI's Bagster too), an item
gets the arrow when it beats what you're wearing. Where the list can't judge an item (before level 55, or
gear it doesn't know), the arrow follows Pawn if you have it: your spec's Pawn scale ("Priest: holy") when
you have it ticked; with no talent points spent, only custom scales, or your spec's scale unticked, every
scale you have ticked counts, so an item better for another spec you track gets the arrow too. Lighter armor
than you're wearing only counts from level 55, and armor your class can't wear yet never does. A one-hander
and an off-hand are weighed as a pair against a two-hander. The arrow is DialogueUI's, so its quest
windows can show the same one, as does DragonUI's quest log on the world map; other addons can ask `JournalGearGuide.IsUpgrade(item)` and
`JournalGearGuide.ShowsArrow(link)`, or have the arrow drawn on a frame with
`JournalGearGuide.IconArrow(frame, icon, link, size)`, as DragonUI's and mod-playerbot-epgp's loot roll lists do.

At the top, **Where to go next** names the two dungeons with the most upgrades for you right now, two more
that are also good, and the raids with the most: a smaller one and a 40-player one (Upper Blackrock Spire counts as a smaller raid). Each says how many
upgrades it has and how many of them are on your list; hover over one to see the items, or click it to open
it in the Journal. Dungeon names are blue and raid names purple, here and on every source line. They're
weighted by how big the upgrades are and how often they drop, with the items your list shows counting most
(hand-picked ones a little more), and an empty slot measured against the best you can get now.

Every step shows where it comes from, how likely it is to drop (*about 1 in 5 runs*), and whether that's
**Easy**, **Medium** or **Hard**. A quest that's part of a chain says so and names the quest it starts
with. Clicking a step:

- **A drop** opens that boss's loot in the Journal.
- **A quest** opens it in the Journal's Quests tab, with its chain.
- If the Quests tab doesn't list it, **a dungeon or raid quest** opens that instance's quests instead,
  and **any other quest** marks where its chain starts on your map, and says so in chat. A chain your
  class trainer (or several quest givers) starts has nothing to mark: the step says who to talk to.

Each step's tooltip says which of these a click does. Shift-click links the item; Ctrl-click tries it on.

Open it with `/gear` (or `/bis`), or from the Journal's tabs (next to Progression).

## What each step shows

| Status | Meaning |
| --- | --- |
| **Now** | You can get it now. |
| **Next** | The upgrade that opens next. |
| **Soon** | It's open at your stage, but you're not the level for it yet. |
| **BiS** | The slot's best in slot: Best in Slot until The Burning Crusade. |
| **Alt** | The other way to fill your hands (a two-hander, or a one-hander with an off-hand), when it's close behind the best in slot. |
| Equipped | You're wearing it. |
| **+N%** | How much better than what you have it is, for your spec. |
| new | You have nothing in that slot yet. |
| In your bags: wear it | You already own it. |
| Opens with *raid* (Stage *N*) / Opens at Stage *N* | Your progression stage keeps it locked until that stage. |
| Requires level *N* | You, or its quest, need a higher level. |
| Easy / Medium / Hard | How easy it is to get: quest rewards are Easy (Medium when they need a dungeon, raid or battleground, or are a dungeon set upgrade past the bracers); drops go by how often they drop; world bosses, raid trash drops and legendary quest chains are always Hard. In Wrath of the Lich King they follow the order you'd go through it: normal dungeons Easy, heroics (and Emblems of Heroism and Valor, Champion's Seals, Wintergrasp and honor gear) Medium, raids (and the later emblems, Exalted and arena gear) Hard. |

A slot's header shows what you wear there and how many upgrades you can get now, **Best you can get now**
when the rest are locked, or **Best in Slot until The Burning Crusade** when nothing beats it.

**Rings and trinkets** come in twos and are mostly unique, so their header shows both you wear, and their
list can have up to six steps: an easier one, the two best you can get now (a best in slot you can get among
them), the one that opens next, and the two best in slot.
They're compared with the weaker of the two you wear, so an upgrade over either counts.

## Which list you see

The list follows your **active talents**: the tree you've put the most points in picks the spec, and the
weapons that go with it (a Combat rogue gets swords and maces, Assassination and Subtlety get daggers),
leaning toward the right speed for each hand (a slow main hand and quick off hand for Combat, a quick
off-hand dagger for the others).
With no talent points spent yet, the list asks you to assign them and shows a typical list for your
class meanwhile (Combat for a rogue).

**Other lists:** the spec in the title ("Classic gear: **Combat** ▾ Rogue") is a button. Click it for any
of your class's lists, with the one your talents pick marked; with **dual spec** it also offers your other
talents' list, compared with what you're wearing now (probably your active spec's gear). Feral druids get
Feral (cat) and Feral (bear) as two lists; one with the Natural Reaction talent gets the bear list by
default, since only tanks take it. The list you picked stays picked until you pick another.

**Weapons that suit the role:** a melee or tank list never offers a caster's weapon (intellect and spell
power with no fighting stats), however much damage it does. The weapon row says **Two-hand** when the list
only has two-handers, which is why there's no off-hand row then, and the ranged row says
**Relic** or **Wand** for the classes that use those. When a caster's main hand mixes the two, each step
says whether it's a two-hander or a one-hander that goes with an off-hand, the off-hand row says it's
"With a one-hander only", and the two ways to fill your hands are weighed against each other: the two-hander,
or the best one-hander with the best off-hand. The better of the two is the last step, best in slot ("the
better choice"); the other stays just above it as **Alt** when it's close behind (within 15%), and goes when
it isn't. The list follows what you wear: with a one-hander on, the
off-hand row stays even when the only upgrade left is a two-hander; with the two-hander on, it goes.

**Titan's Grip:** a Fury warrior with Titan's Grip gets the **Fury (Titan's Grip)** list, where either hand
takes a two-hander or a one-hander (each step says which). Titan's Grip costs 10% damage with a two-hander
on, so two-handers count for that much less. Without the talent, the Fury list is two one-handers.

**Paladins:** Holy heals with a one-hander and a shield or held off-hand, never a two-hander; Protection
tanks with a one-hander and a shield; Retribution uses two-handers. Each has its own librams, counted for
what they do (Libram of Divinity and Libram of Light for Flash of Light, Libram of Truth for Devotion
Aura's armor, Libram of Hope for cheaper seals).

**Hunters:** the three specs share one gear base (Survival counts agility a little higher) but each has its
own glyphs and talent build. The ranged weapon slightly prefers a slow one, since Steady, Aimed and Multi-Shot
hit for a whole swing; the melee weapon is there for its stats. Ammo is with the consumables: the best arrows
and bullets, which take effort, next to the cheaper ones from ammo vendors, each tooltip saying which it is.
Below the glyphs, the **Pet** section shows your pet's level, happiness and unspent talent points, which pet to
have (in Wrath a wolf, for Furious Howl; Beast Mastery may take a spirit beast instead), and where to tame one near
your level, with the rare wolves. In Wrath it lists Warcraft Tavern's Ferocity talent build too, which a DragonUI
that keeps pet builds can save (the pet book by the title).

**Death Knights** start at level 55, with Classic's lists to 60, The Burning Crusade's to 70 and Wrath's to 80, raids
included. Blood opens on its tank list with the Spell Deflection talent, else on its damage list; Frost wields a one-hander in
each hand, Unholy a two-hander. Their weapons take runes in place of enchants: the row names the best rune for that hand at your
level, and its tooltip what it does and where to put it on.

**Shamans:** Enhancement wields a two-hander until it has the Dual Wield talent, then a one-hander in each hand,
slow ones (Stormstrike counts a dagger's attack power at 1.7 speed, and Windfury and Lava Lash hit for a whole
swing), so a dagger loses up to a fifth of its value. Each spec has its own totems, counted for what they do.

**Feral weapons:** in Cat and Bear Form a weapon's damage doesn't count, but the realm turns any weapon's
damage past 54.8 per second into feral attack power (14 for each point above it). Only two-handers get
there, so a feral druid's list shows two-handed weapons only, with no off-hand.

Steps are compared with what you **wear and carry** in your bags. Quest chains are the ones your faction
starts.

## Expansions

Each list covers levelling through its expansion and that expansion's level cap.

| Your level | List |
| --- | --- |
| up to 60 | Classic |
| 61 to 70 | The Burning Crusade |
| 71 to 80 | Wrath of the Lich King |

Reaching 61 means you've moved on to Outland (mod-individual-progression keeps you at 60 until then), so
Classic gear stops being the goal. Anyone still after Classic gear is at 60 and sees the Classic list.

You can open the list at any level. Below level 55 (65, 75 for the later lists) it's a **preview**: the
list as it will be at the level cap, at your progression stage, so you can see what you're working
towards, each step you're not the level for marked **Soon** and *Requires level N*. From 55 it compares with what you're wearing, and
suggests dungeons near your level.

**Weapon skills** you haven't learned show as an icon left of the consumables, with how many: hover it for each
skill, your side's cities whose weapon master teaches it, and the price, the ones your list uses first. Until
the dungeon advice starts, **Where to go next** also names the fewest cities to visit for the ones you can
learn now. Once you know them all it's gone, and the addon doesn't look again.

In Classic, your progression stage decides which raids are open: Molten Core from the start, then Onyxia
(stage 1), Blackwing Lair (2), Zul'Gurub (3), Ahn'Qiraj (4) and Naxxramas (6). When the Journal gives a
different stage for a raid on your realm, the tab uses the realm's.

## How the lists are made

**Hybrid**: hand-picked best-in-slot items, filled in by stat weights from your realm's own data.

- **Where items come from** was worked out from the realm's world database: AzerothCore's tables with
  mod-individual-progression's Classic item and loot changes applied. That covers boss and chest loot
  (with drop chances, all of an instance's bosses counted together), quest rewards and vendors. Quest
  rewards follow the module's stage gating (the Scourge Invasion at 6, and so on), except Dungeon Set 2, which counts as
  open from the start unless `/gear set2 late` says it opens at stage 3. Rewards for raid tokens, such as the tier 2.5 and 3 sets and Head of Onyxia's rewards, count as
  part of that raid. Classic's rewards behind the Darkmoon Faire are left out, and so is anything only a world
  event brings (the Darkmoon Faire's vendors, the Scourge Invasion's bosses). The Burning Crusade's Darkmoon
  cards (Crusade, Vengeance, Madness) are on the lists that hand-pick them, as Hard: their tooltip says when
  the Faire is next in town, from the in-game Calendar.
- **World bosses and PvP** count too, all as bigger asks than a dungeon or raid step at the same point:
  Azuregos, Lord Kazzak and the four Emerald dragons (from Blackwing Lair's stage, as the module phases them
  in), always Hard; gear bought with honor from the battlegrounds' quartermasters, with the reputation it
  needs (Don Julio's Band: 5,000 honor, Exalted with your side of Alterac Valley), Medium or, from Revered,
  Hard; Alterac Valley's quests (Bloodseeker), Medium; and the PvP rank gear mod-individual-progression
  sells again, with the rank it needs and the rank you have (from the game, so a server's settings can't
  make it wrong), Hard from rank 12. Each side only sees its own.
- **Odd ways to get things** count too: bosses the realm summons rather than spawns (Gyth, and the six that
  take turns in Blackrock Depths' Ring of Law, each counted as a sixth of a chance), quests that need
  something skinned (Breastplate of Bloodthirst, which only shows for skinners, counting skill from gear
  like Finkle's Skinner), and, for hand-picked items
  with no other way to get them, random world drops (Idol of the Moon), marked Easy, Medium or Hard by how
  many kills they take (rare spawns with better odds, like Skarr the Unbreakable, named apart), or raid trash drops (Nightslayer Bracelets in Molten Core), always Hard.
- **Yearly events** with gear at level 80 (Apothecary Hummel in Love is in the Air, Ahune at Midsummer, Coren
  Direbrew at Brewfest, the Headless Horseman at Hallow's End) count only while they're on. In the 14 days before, an
  item that beats the easy ones you can get now shows with the day its event starts. While one is on with an upgrade
  for you, it's the first line of Where to go next. The dates are the realm's, from the in-game Calendar. One you
  already have counts all year. Game masters can see the list as on another day with `/gear test 10/02/2027`
  (day/month/year), until `/gear test off` or a reload.
- **Things to know** before you go are on the source line and in the tooltip: bosses you have to summon
  (Lord Valthalak's Brazier of Beckoning, say), ones that take turns (the Ring of Law, Zul'Gurub's Edge of
  Madness), gear whose use effect only works so many times, and the odd item that needs explaining
  (Breastplate of Bloodthirst's Skinning 310). The data build names any summoned boss without a note.
- **Item stats**, including the *Equip:* lines (attack power, crit, hit, spell power and the rest), come
  from the item table and the client's Spell.dbc.
- **Stat weights** for every spec are in `Profiles.lua`.
- **Hand-picked items** in `Curated.lua` win their raid or dungeon step over the stat-weighted pick. They
  cover every Classic class: **Rogue** (swords and maces, and daggers), **Priest** (Holy and Discipline, and
  Shadow), **Druid** (Balance, Feral cat, Feral bear and Restoration), **Warlock** (Affliction and
  Demonology, and Destruction), **Mage** (Arcane, Fire and Frost), **Warrior** (Arms; Fury, with and
  without Titan's Grip; Protection), **Paladin** (Holy, Protection and Retribution), **Hunter**
  (Beast Mastery, Marksmanship and Survival), **Shaman** (Elemental; Enhancement, with and without Dual Wield;
  Restoration) and **Death Knight** (Blood for damage and for tanking, Frost and Unholy).

## Version changelog

| Version | What's in it |
| --- | --- |
| **3.2.3** (now) | When the best you can get now is from a raid, the best you can get without raiding is shown too, in a row of its own (Devilsaur Leggings before Bloodfang Pants, for example). |
| 3.2.2 | Upgrade arrows that follow Pawn (where the list can't judge an item) also show on heavier armor than you're wearing, such as mail over leather, and from level 55 on lighter armor; never on armor your class can't wear yet. |
| 3.2.1 | The upgrade arrow shows in the Need or Greed windows, where it never did, and keeps up when you change gear while a roll runs; other addons can have it drawn on their own loot roll lists (`JournalGearGuide.IconArrow`). The tooltip lines show there and in the loot window even when the game doesn't tell which item a tooltip is for. |
| 3.2.0 | The dungeon set upgrades (Dungeon Set 2): a blue piece's tooltip says to keep it and what it upgrades to, and a step's tooltip says which pieces its quest takes. The chain counts as open from the start, or from stage 3 with `/gear set2 late`. Those past the bracers count as Medium. Fixed: Blood Elf Paladins and Draenei Shamans had none of the upgrades; the helm's and chest's chain started at the wrong quest; some blue pieces read as raid tokens ("Roll Need" while you wore them); Kirtonos the Herald's and Death Knight Darkreaver's loot was missing; Beads of Ogre Mojo and Beads of Ogre Might were only offered to Druids; the tooltip lines blinked while you hovered over a bag or worn item, and now take a fraction of the time to work out. |
| 3.1.0 | Gear from the yearly events' bosses at level 80 (Love is in the Air, Midsummer, Brewfest and Hallow's End), only while the event is on or starts within 14 days, with its dates from the in-game Calendar. While it's on with an upgrade for you, it comes first in Where to go next. |
| 3.0.0 | Wrath of the Lich King complete: every class has its lists for levels 71 to 80, with Death Knight's lists for levels 55 to 80 (Blood damage, Blood tank, Frost with a weapon in each hand, and Unholy): Classic, The Burning Crusade and Wrath, which is checked against Warcraft Tavern, with gems, enchants, sigils, glyphs, consumables and talent builds. The best rune for each weapon, in place of an enchant. Fixed (every class): the Ashen Verdict's strength ring (Ashen Band of Endless Might) now counts as obtainable. |
| 2.9.0 | Shaman's Wrath lists for levels 71 to 80 (Elemental, Enhancement with and without Dual Wield, and Restoration), checked against Warcraft Tavern for every phase, with gems, enchants, totems, weapon imbues and consumables. |
| 2.8.0 | Warrior's Wrath lists for levels 71 to 80 (Arms, Fury with and without Titan's Grip, and Protection), checked against Warcraft Tavern for every phase, with gems, enchants, ranged weapons and consumables. |
| 2.7.0 | Warlock's Wrath lists for levels 71 to 80, checked against Warcraft Tavern: Affliction and Demonology each get their own (they share one in Classic and The Burning Crusade), and Destruction, with gems, enchants and consumables. Fixed: Druid's Wrath lists judged items by The Burning Crusade's stat values instead of Wrath's. The weapon skills your class can still learn: an icon by the consumables with where each is taught, and, while dungeon advice hasn't started, which cities to visit in Where to go next. Wrath's Engineering icon lists the Saronite Bomb. |
| 2.6.0 | Druid's Wrath lists for levels 71 to 80 (Balance, Feral cat, Feral bear and Restoration), checked against Warcraft Tavern for every phase, with gems, enchants, idols and consumables. Idols count for what their effect adds. Fixed (every class in Wrath): the ring and trinket rows could suggest a normal and a heroic version of the same item as your two, which can't be worn together (Unidentifiable Organ, Deathbringer's Will, the Ashen Verdict's rings). Svala Sorrowgrave's loot (Utgarde Pinnacle), Eck the Ferocious's (Heroic Gundrak) and what the Venture Coin vendors sell now count as sources. Looting no longer rebuilds the whole list for the tooltips and arrows: only when gear it knows comes or goes, or what you wear, your level, talents, professions or stage change, and never below the level gearing starts at (55, 65 and 75). |
| 2.5.0 | Hunter's Wrath lists for levels 71 to 80 (Beast Mastery, Marksmanship and Survival), checked against Warcraft Tavern for every phase, with gems, enchants, ammo and consumables. A Pet section for Hunters in every expansion: your pet's level, happiness and talents, which pet to have and where to tame one; in Wrath, the Ferocity talent build, saved to DragonUI where it keeps pet builds. Retribution's Darkmoon Card: Greatness is the strength one. Where a list has more than one potion, each in-fight potion's tooltip says you get one per fight, and which is the recommended one (in every expansion). |
| 2.4.0 | Paladin's Wrath lists for levels 71 to 80 (Holy, Protection and Retribution), checked against Warcraft Tavern for every phase, with gems, enchants, librams and consumables. The Culling of Stratholme's wave bosses, Chrono-Lord Epoch and Gundrak's Drakkari Elemental now count as sources for every class. A sharpening stone or a weightstone is recommended for the weapon you have on (in every expansion). |
| 2.3.0 | Mage's Wrath lists for levels 71 to 80 (Arcane, Fire and Frost), checked against Warcraft Tavern for every phase, with gems, enchants and consumables (including a Mana Gem to conjure before the fight). Mages and priests in Wrath get their weapon oil back (Brilliant Wizard Oil, Superior Wizard Oil before it), and Holy and Discipline their Dark Rune. |
| 2.2.0 | Priest's Wrath lists for levels 71 to 80, checked against Warcraft Tavern for every phase: Discipline and Holy each get their own (they share one in Classic and The Burning Crusade), and Shadow. Halls of Stone's Tribunal chest and the Violet Hold's Cyanigosa now count as sources, and a weapon enchant's proc counts for the specs that want it (Black Magic for Shadow). In Wrath, the enchants only a profession can put on its own gear are suggested when you have it (a tailor's embroidery, an enchanter's ring enchants, a leatherworker's fur lining, an engineer's tinkers, a scribe's shoulder inscription, and a blacksmith's extra socket beside the enchant), and engineers get their injector kits and sapper charges. |
| 2.1.0 | Wrath of the Lich King in beta, with Rogue's lists for levels 71 to 80 (Assassination and Combat), checked against Warcraft Tavern for every phase. Its gear steps follow the order you'd go through it: normal dungeons, then heroics, then raids. Combat prefers swords in every expansion (axes still count), and upgrade arrows know The Burning Crusade's and Wrath's items. |
| 2.0.1 | Data from mod-individual-progression's latest version: the Alliance Paladin's Lamellar PvP pieces need their PvP rank (11, 12 or 14), as the other classes' do, instead of reading as gold buys. |
| 2.0.0 | The Burning Crusade complete: every class has its lists for levels 61 to 70, with Warrior's (Arms, Fury, Fury with Titan's Grip, Protection) checked against the meta guides for every phase. Legendary items (the Warglaives of Azzinoth, Thori'dal) count as a big ask, with the best of the rest beside them. Warriors, Retribution, Enhancement and the tanks recommend a healing potion, and Gear Guide waits for your progression stage after a reload. |

<details><summary>Click to read more</summary>

| Version | What's in it |
| --- | --- |
| 0.1.0 to 0.1.8-alpha | Classic lists for every spec, hand-picked items for Rogue and Priest; Now, Soon, Next and BiS steps; a preview below level 55; Where to go next; "On your gear list: Roll Need" on item tooltips; quests open in the Journal. |
| 0.1.9 to 0.1.13-alpha | Enchants for what you wear (with a pre-raid step), glyphs and consumables for Rogue and Priest, stat caps, Engineering gear. |
| 0.1.14 to 0.1.19-alpha | Rogue and Priest lists re-checked against current Classic guides and the realm. |
| 0.2.0-alpha | Rogue and Priest finished: weapon speeds, spec poisons, which elixirs stack, glyph swaps, and a way up from dungeons through Upper Blackrock Spire to the big raids. |
| 0.2.1 to 0.2.8-alpha | Druid: hand-picked lists, glyphs and consumables for Balance, Feral (cat and bear) and Restoration; feral attack power from weapons; world drops, Ring of Law bosses and skinning quests; level 80 talent builds saved to DragonUI. |
| 0.3.0-alpha | Druid finished, with the spec switcher in the title, one-hand or two-hand plans, things to know about bosses and items, and talent builds for DragonUI. |
| 0.3.1 to 0.3.4-alpha | Warlock: hand-picked lists, glyphs and consumables for Affliction and Demonology (shadow) and Destruction (fire); talent builds for all three; spell hit from talents counted toward the hit cap; consumables only once your stage opens them, with a stand-in before then; glyph swaps that fill your open sockets with the best glyphs first. |
| 0.4.0-alpha | Warlock finished. |
| 0.4.1 to 0.4.4-alpha | Mage: a list each for Arcane, Fire and Frost, with hand-picked items, glyphs and consumables; talent builds for all three, and two books for Fire (Torment the Weak and Frostfire Bolt). With no talent points spent, the title names the list it shows, in grey. Renamed from JournalGearBIS to JournalGearGuide (the Gear Guide tab); green upgrade arrows on item icons. |
| 0.5.0-alpha | Mage finished, as Journal: Gear Guide. |
| 0.5.1 to 0.5.3-alpha | Warrior: hand-picked lists, glyphs and consumables for Arms, Fury and Protection, a Fury (Titan's Grip) list, the tank defense cap, and talent builds for all three. Upgrade arrows judge a one-hander and an off-hand as a pair against a two-hander, and follow your spec's Pawn scale; a craft whose recipe drops in a raid is that raid's step. |
| 0.6.0-alpha | Warrior finished. |
| 0.6.1 to 0.6.4-alpha | Paladin: hand-picked lists, librams, glyphs and consumables for Holy, Protection and Retribution, Holy without two-handers, and talent builds for all three. Loot from chests a script spawns (the Gordok Tribute, the Four Horsemen Chest) and from Lord Hel'nurath; Quel'Serrar and Thunderfury from their quest chains, counted as Hard, with an easier raid step before them. Fury slightly prefers slow weapons in both hands. |
| 0.7.0-alpha | Paladin finished. |
| 0.7.1 to 0.7.2-alpha | Hunter: hand-picked lists, glyphs and consumables (with ammo) for Beast Mastery, Marksmanship and Survival, a slight slow ranged weapon preference, Rhok'delar and Lok'delar from their quest chain, and talent builds for all three. |
| 0.8.0-alpha | Hunter finished. |
| 0.8.1 to 0.8.3-alpha | Shaman: hand-picked lists, totems, glyphs and consumables for Elemental, Enhancement and Restoration, Enhancement dual wielding with the Dual Wield talent, and talent builds for all three. Atiesh only for the class its quest is for. Totem of the Storm (a world drop); hand-picked raid trash drops (Nightslayer Bracelets, Neretzek); the better way to fill your hands last as best in slot, the other as Alt when close. World drops name rare spawns apart from the mobs that make up the odds, and a cheaper step stays before a Hard one. |
| 0.9.0-alpha | Shaman finished. |
| 0.9.1 to 0.9.4-alpha | World bosses (Azuregos, Lord Kazzak, the Emerald dragons), PvP gear (battleground quartermasters with their reputation and honor, Alterac Valley's quests, the PvP rank gear with your rank, from your own side's vendors only and not the officers' halls' quartermasters, which the module only shows from The Burning Crusade on), big asks in a row of their own after the easier step, and equal values breaking the same way every time. |
| 1.0.0 | The full Classic version: hand-picked lists, talent builds, glyphs and consumables for every Classic class (Rogue, Priest, Druid, Warlock, Mage, Warrior, Paladin, Hunter and Shaman), with world bosses and PvP gear. |
| 1.0.1 to 1.0.12-alpha | The Burning Crusade, first steps: Rogue's list for levels 61 to 70, checked against the meta guides for every phase (heroic dungeons, Badge of Justice and reputation gear, arena and honor gear, gems for each socket), Bind on Pickup crafts only for crafters and Sunwell Plateau's patterns at its stage, stat caps judged on what you wear, with their breakdown (hit past the cap at half its worth for dual-wielders, and a list that steers away from surplus hit), gem plans that switch your meta gem on (cheaper gems in items you'll replace), the gems for what you wear on each slot, vendors flagged on your map, and a Gear Guide button in DragonUI's micro menu; every list (Classic too) now shows the best you can get, with the best of the easier upgrades before it, and counts every upgrade, however small. |
| 1.1.0 | The Burning Crusade in beta, with Rogue's list for levels 61 to 70 (Assassination and Combat), checked against the meta guides for every phase. |
| 1.1.1 to 1.1.2-alpha | Priest's lists for levels 61 to 70 (Holy and Discipline, and Shadow), checked against the meta guides for every phase, with 3.3.5's spell power and Shadow's higher hit cap; The Lurker Below's loot, and The Burning Crusade's crafts from before its first item (Frozen Shadoweave, Primal Mooncloth, Spellfire, Eternium Runed Blade); Misery's spell hit counted toward the cap. |
| 1.2.0 | The Burning Crusade's Priest lists for levels 61 to 70 (Holy and Discipline, and Shadow), checked against the meta guides for every phase. |
| 1.2.1-alpha | Mage's lists for levels 61 to 70 (Arcane, Fire and Frost), checked against the meta guides' sets for every phase: Fire with Tempest's four-piece, Arcane and Frost keeping Tirisfal's two-piece. |
| 1.3.0 | The Burning Crusade's Mage lists for levels 61 to 70 (Arcane, Fire and Frost), checked against the meta guides for every phase. |
| 1.3.1 to 1.3.2-alpha | Paladin's lists for levels 61 to 70 (Holy, Protection and Retribution), checked against the meta guides' sets for every phase, with 3.3.5's rules: Holy's intellect, and a Protection list that values strength and avoidance over spell damage; librams worth their effect. |
| 1.4.0 | The Burning Crusade's Paladin lists for levels 61 to 70 (Holy, Protection and Retribution), checked against the meta guides for every phase. |
| 1.4.1 to 1.4.5-alpha | Warlock's lists for The Burning Crusade (Affliction & Demonology, Destruction). Engineering's goggles and Jewelcrafting's figurines on every TBC list, for those with the profession. Where to go next shows Karazhan and Zul'Aman, the 10-player raids, beside the best 25-player raid. Shattrath City's quest rewards; Darkmoon Card: Crusade (Shadow Priest, Mage), Vengeance (Protection Paladin) and Madness (Rogue, Retribution) from their decks, counted as Hard, with when the Darkmoon Faire is next in town from the Calendar. |
| 1.5.0 | The Burning Crusade's Warlock lists for levels 61 to 70 (Affliction & Demonology, and Destruction), checked against the meta guides for every phase. Engineering's goggles and Jewelcrafting's figurines on every TBC list; Shattrath City's quest rewards; Darkmoon cards from their decks (Hard), with when the Faire is next in town; Karazhan and Zul'Aman beside the best 25-player raid. |
| 1.5.1 to 1.5.2-alpha | Druid's lists for The Burning Crusade (Balance, Feral cat and bear, Restoration), checked against the meta guides for every phase. Improved Faerie Fire's spell hit counts (Classic too). Warlock's TBC lists get their own weights (1.5.0 used its Classic ones). The Burning Crusade's flasks show where they come from (discovered by Alchemists), and Dark Rune where it drops. |
| 1.6.0 | The Burning Crusade's Druid lists for levels 61 to 70 (Balance, Feral cat and bear, Restoration), checked against the meta guides for every phase. Improved Faerie Fire's hit counts; Warlock's TBC lists use their own weights; every flask and consumable says where it comes from. |
| 1.6.1 to 1.6.5-alpha | Shaman's lists for The Burning Crusade (Elemental, Enhancement, Restoration), checked against the meta guides for every phase. Recommended consumables can show a spell of your own: a Shaman's weapon imbues (Flametongue, Windfury, Earthliving) in place of an oil or a stone. Fixed: the list stayed empty when you wore two rings or trinkets of the same value (two of no value, say); the window's title read only "Gear Guide" when opened with /gear or the Gear Guide button; and two items worth the same could swap places between versions. Enhancement's consumables gain Super Mana Potion and Super Healing Potion. Classic's melee lists (Rogue, Retribution, Enhancement, Feral Cat) recommend Clamlette Magnifique, an hour of attack power, in place of Grilled Squid's ten minutes of Agility, and Warriors Smoked Desert Dumplings; recipes taught by a quest now show it as their source. |
| 1.7.0 | The Burning Crusade's Shaman lists for levels 61 to 70 (Elemental, Enhancement with a two-hander or two weapons, Restoration), checked against the meta guides for every phase. Recommended consumables can show your own spells: a Shaman's weapon imbues. Recipes a quest teaches count as sources, and Classic's melee lists recommend hour-long Clamlette Magnifique (Warriors: Smoked Desert Dumplings). |
| 1.7.1 to 1.7.2-alpha | Hunter's lists for The Burning Crusade (Beast Mastery, Marksmanship, Survival), checked against the meta guides for every phase: Beast Lord's four-piece into the raids, then Rift Stalker's and Gronnstalker's. Recommended consumables show only the ammo your bow, crossbow or gun fires (Classic too), and food for your pet. Where to go next names raids in the order you'd do them (Karazhan, Gruul's Lair, Magtheridon's Lair, Serpentshrine Cavern, Tempest Keep, Zul'Aman, Hyjal Summit, Black Temple, Sunwell Plateau; in Classic Upper Blackrock Spire, Molten Core, Onyxia, Blackwing Lair, Zul'Gurub, Ahn'Qiraj, Naxxramas), and shows them in the dungeon lines once the dungeons have nothing left for your list. Fixed: the other faction's vendors (Honor Hold, Thrallmar, Kurenai, the Mag'har, Horde and Alliance gold vendors) no longer show as a way to get an item. |
| 1.8.0 | The Burning Crusade's Hunter lists for levels 61 to 70 (Beast Mastery, Marksmanship, Survival), checked against the meta guides for every phase. Recommended consumables show only the ammo your ranged weapon fires, and food for your pet. Where to go next names places in the order you'd do them: dungeons with items for your list, then the raids worth going to, earliest first. Fixed: the other faction's vendors no longer show as a way to get an item. |
| 1.8.1 to 1.8.3-alpha | Warrior's lists for The Burning Crusade (Arms, Fury, Fury with Titan's Grip, Protection), checked against the meta guides for every phase: Warbringer's battlegear into Phase 1, Destroyer's four-piece in Phase 2, Onslaught's two-piece from Black Temple, the Warglaives of Azzinoth; Protection through Warbringer's, Destroyer's and Onslaught's armour. Legendary items (the Warglaives, Thori'dal) count as a big ask, with the best of the rest beside them; Warriors, Retribution, Enhancement and the tanks recommend a healing potion, and Gear Guide waits for your progression stage after a reload instead of briefly showing every stage open. |

</details>

## Requirements

- **[mod-forever-journal](https://github.com/EvilTactician/wow-mod-forever-journal)** (my fork): the Journal addon on your client and the module on the realm. This fork is
  required: the tab builds on hooks only it has, such as opening a quest in the Quests tab. The tab gets
  your progression stage, each raid's stage on your realm, and the boss and quest pages it opens from it.
- **[mod-individual-progression](https://github.com/Grimfeather/mod-individual-progression)** on the
  realm. Without it, every raid counts as open.
- **[DragonUI](https://github.com/EvilTactician/wow-addon-DragonUI)** (my fork), recommended: the tab is
  built and tested with it. It may well work without, but if something looks out of place, that's why.
  Saving talent builds needs it.

Nothing needs installing on the server beyond those two modules.

## Installation

**[Download the latest version](https://github.com/EvilTactician/JournalGearGuide/archive/refs/heads/main.zip)**

1. Open the downloaded `JournalGearGuide-main.zip`. Inside is a folder called `JournalGearGuide-main`, and
   inside that is the `JournalGearGuide` folder: that's the one you need. The outer folders are just
   GitHub's packaging, and `tools` is only for regenerating the data.
2. Copy that inner `JournalGearGuide` folder into `World of Warcraft\Interface\AddOns`. It must keep that
   exact name, so `Interface\AddOns\JournalGearGuide\JournalGearGuide.toc` is where the files end up, not
   inside a `JournalGearGuide-main` folder. This addon used to be called JournalGearBIS: if you have a
   `JournalGearBIS` folder there, delete it.
3. Make sure **Journal** is installed and enabled.
4. Restart the game. A `/reload` isn't enough the first time, because the game only finds new addons
   when it starts.

## Customising

- **`Curated.lua`**: the hand-picked items for each spec. Add an item ID to a spec's list and it wins its
  step. `{ 11815, 45 }` also gives an item whose strength is a proc or use effect (Hand of Justice) a
  value, in the spec's own units.
- **`Profiles.lua`**: what each stat is worth to each spec, and which weapons it uses.
- **`Data.lua`** and **`Extras.lua`**: generated from the realm's database; don't edit them by hand.
  Regenerate them with the tools below. Glyphs, consumables and proc enchants' values are hand-picked in
  `tools/curated.py`.

## Regenerating the data (tools)

Please note that for a normal user, this is never necessary. This is only for people who have a heavily customised server and want to generate a version of this addon which takes into account all the custom items on their server. If you have a standard AzerothCore server with mod-individual-progression, the addon works as it is now.

`tools/` builds `Data.lua`, `Extras.lua`, `Profiles.lua`, `Curated.lua` and `DataTBC.lua` (The Burning Crusade)
from AzerothCore's world database and mod-individual-progression's SQL. If you regenerate, edit `profiles.py`,
`curated.py` and `curated_tbc.py` there rather than the Lua copies. You need Python 3 and:

- the `data/sql/base/db_world` folder of [azerothcore-wotlk](https://github.com/Grimfeather/azerothcore-wotlk) (Grimfeather's fork, the realm's core)
  (set `GEARBIS_AC` to it)
- the `data/sql/world/base` folder of mod-individual-progression (`GEARBIS_MOD`)
- these DBC files: `python3 tools/rangezip.py <file>` fetches just that file from AzerothCore's
  client-data release

```
for f in Spell AreaTable SpellItemEnchantment SpellItemEnchantmentCondition SkillLine SkillLineAbility GlyphProperties GemProperties Talent TalentTab ItemExtendedCost FactionTemplate WorldMapArea; do python3 tools/rangezip.py $f.dbc; done
python3 tools/sqlload.py     # a few minutes: loads the tables and applies the module's changes
python3 tools/extract.py     # where every item comes from
python3 tools/gen.py         # writes the Lua files into JournalGearGuide/
python3 tools/extract_tbc.py # The Burning Crusade's sources
python3 tools/gen.py tbc     # writes DataTBC.lua
```

## Things to know

- **Stat weights are rules of thumb.** Hand-picked items fix the cases weights get wrong (set bonuses,
  procs), so the best in slot and the raid steps follow the guides. Between them, steps that aren't
  hand-picked are a good stat-for-stat path rather than a theorycrafted one.
- **Crafted gear** comes from hand-picked items (Devilsaur, Truefaith Vestments, Hide of the Wild) and
  profession gear (Engineering goggles); other crafted gear isn't on the lists yet. Crafted gear that binds
  on pickup (Truefaith Vestments, Robe of the Void) only shows for a crafter of that profession. Crafted
  gear whose recipe drops in a raid (Lionheart Helm) comes after the dungeon steps, as that raid's step.
- **Consumables found only in the open world** (Winterfall Firewater) have a note in place of a source:
  only instance drops, quests, vendors and crafting are worked out.
- **Random-enchant items** you wear ("of the Monkey") are read from their tooltip, in English.
- **Bank items** aren't checked, only your bags.
- **Realm settings** aren't visible to an addon, such as `AllowEarlyDungeonSet2` (`/gear set2` sets it) or the kills
  each PvP rank needs. The lists assume mod-individual-progression's defaults for the rest, and rank gear only says the rank it needs
  and the rank you have.
- **Journal updates:** the tab uses the Journal's widgets and data functions, so a large Journal update
  may need a matching update here.

## Credits

- [mod-individual-progression](https://github.com/Grimfeather/mod-individual-progression), the
  progression stages and the Classic item and loot changes.
- [AzerothCore](https://www.azerothcore.org/) for the world database the item sources come from.
