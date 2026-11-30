### ⚠️ This is a community-maintained changelog and may be updated slower than [README.md].
For any contributors wanting to help push changes faster, check the [guidelines].

# Changelog

## 1.32.0 - Too Lazy To List

### Added ✅
- New lightning/flame card: Fulgurite (4 ltn, 4 flm)
  - Your lightning hits set people on fire now, harder hits burn longer 🔥⚡
- New admin command: /god

### Changes 🛠️
- Decreased Earth Stab damage (22 -> 20)
- Decreased Earth Stab posture multiplier (3x -> 2x)
- Quake, Smash uppercut and Stronger Left are easier to parry (-0.04s -> +0.04s)
- Increased Raijin parry window (+0.1s -> +0.2s)
- Raijin zaps don't stun anymore
- Freeze has hyper armor at the end of its windup
- Getting parried with Blight now stuns you (1s)
- Jolt Kick, Strong Left and Stronger Left stop lunging when parried
  - No more sliding out of the punish 🫵
- Cero can't tunnel through thick stuff anymore (stops after 10 studs of solid)
- Your combat timer restarts when you get hit
- Tap the combatants skull to see names on mobile
- Air said "alot of small balancing im too lazy to list" so these are the ones I found 😤

<br><sub>2026-11-29</sub>

## 1.31.0 - Raijin

### Added ✅
- New lightning ability: Raijin (10 ltn)
  - Hold to pour blue lightning into whoever you're facing. The longer you hold, the faster it eats your mana
  - Air didn't put this one in the notes 💀
- Vaulting, climbing and sliding make sounds now

### Changes 🛠️
- Vaulting and climbing feel smoother and more consistent
- Increased Quake cooldown (15s -> 24s)
- Umbrage grabs its target now and the dive carries you both forward
- Some terrain destruction changes (Mace heavy, Huozai)

<br><sub>2026-11-24</sub>

## 1.30.1 - Light Weapon Nerf

### Added ✅
- New Rating tab in settings shows your fight history
  - A new rating system is coming to replace elo
- The sea has a mesh now 🌊

### Changes 🛠️
- Increased light and medium weapon M1 wind ups (+0.02s)
  - Fist, Vise, Canine, Dagger (0.38s -> 0.40s)
  - Rah, Rapier, Sumiya Needle, Katana (0.40s -> 0.42s)
  - Bo Staff (0.42s -> 0.44s)
  - Claymore, Sword (0.44s -> 0.46s)
  - Scimitar, Spear (0.46s -> 0.48s)
  - Heavy weapons' M1s didn't change
- Some aerial/sprint attacks now wind up as slow as their M1s (Claymore, Spear, Executer, Hammer, Mace, Slayer, great axes)
- Every weapon uses the same M1 combo reset rule now
- Decreased Fist heavy damage (19 -> 18)
- Huge code cleanup (the diff is scary)

<br><sub>2026-11-16</sub>

## 1.30.0 - Creation

### Added ✅
- New creation ability: Rifle Volley (6 crt)
  - Summon a wall of rifles that lock on and shoot one after another 🔫
- New fortitude card: Second Heart (10 ftd, needs Fortitude)
  - Once per life, the hit that would knock you down leaves you standing at 10 hp. Executions still kill
- Cool new realistic sparks on parries, Splinter Guard, bullets hitting walls, etc
- New admin commands: mimic and watch
  - Strictly for content purposes 🎥

### Changes 🛠️
- RPG rocket sticks into whoever it hits, shoves them, then blows up 1s later
  - Point blank RPG won't blow you up anymore
  - Sticking into a block breaks guard
- Umbrage is a bit easier to parry

<br><sub>2026-11-14</sub>

## 1.29.0 - Flying Dirt

### Added ✅
- New earth ability: Terralift (10 ert)
  - Bite a 40 stud ball out of the ground and fly it around for a minute. Does no damage, it's just tuff
- You can rename your slot in Settings > Slot
- Player list shows when someone can't chat

### Changes 🛠️
- Bleed, burn and shock keep people in combat now and count towards kill credit
- Increased Lightning parry window (+0.1s)
- Removed Sumiya Needle heavy's second hit (less endlag)
- Scimitar heavy is easier to dodge (-0.08s -> -0.06s)
- Slayer heavy has a windup effect
- Cleaned code

<br><sub>2026-11-12</sub>

## 1.28.3 - Light Weapons

### Added ✅
- New Sumiya Needle heavy attack 🎣
- Daggers share a running heavy attack

### Changes 🛠️
- Earth Stab has a tiny windup effect
- Swimming resets your climbs
- Blocking can't stop hits from behind during the parry end frames anymore
- Adjusted Dagger and Canine M1 animations

<br><sub>2026-11-07</sub>

## 1.28.2 - Sword Got A Heavy

### Added ✅
- New Sword heavy attack (16 dmg, 8s cooldown)

### Changes 🛠️
- Increased Lion Fall stance (0.4s -> 0.5s), same as the other counters now
- Decreased Toshi Counter mana cost (20 -> 10)
- Toshi Counter glows while active and steps in if the attacker is far away
- Frenzied Form doesn't work on true stunned (guard broken) people anymore
- Decreased Frenzied Form posture downside (-20 -> -15)
- Increased Scimitar whiff crit cooldown (4s -> 6s)
- Scimitar heavy is easier to dodge (-0.1s -> -0.08s)
- Drop Kick is a bit easier to parry (+0.04s)
- Fixed Underdog breaking against things without a humanoid (like the train 🚂)

<br><sub>2026-10-23</sub>

## 1.28.1 - Counters Were WAY Too Overpowered

### Changes 🛠️
- All counters have a 20s cooldown now, cut in half to 10s if you land one
- Increased all counter wind ups (0.1s -> 0.2s)
  - You can't react with them anymore, you actually have to predict 🔮
- Prediction gives you a small white highlight while it's active
- Getting hit by Smash's uppercut guarantees the slam
- Quick Step turns off if you M1 (no more going invisible during your windup)

<br><sub>2026-10-19</sub>

## 1.28.0 - Pointy Dirt

### Added ✅
- New earth ability: Earth Stab (4 ert)
  - A rupture burrows to your target and a spike erupts under them
- Scimitar has a two part heavy now (12 dmg each, press it twice)
- Healing can repair destruction now
- The train has cool sounds

### Changes 🛠️
- Boulder Kick soft-locks onto targets (30° cone)
- Decreased Boulder Kick wind up (0.1s faster)
- Boulder Kick digs a shallower hole so people stop falling in
- Decreased Boulder Kick requirement (4 ert -> 3 ert)
- Blood Chain applies bleed on hit (4s)
- Balance doesn't need an effect on you to cast anymore
- Mobile players are harder to parry (-0.1s) :)

<br><sub>2026-10-16</sub>

## 1.27.0 - Choo Choo

### Added ✅
- New train station on the main map 🚂
- New light/dark ability: Balance (6 lgt, 6 drk)
  - Splits the time left on effects and the posture evenly between you and everyone you're fighting, and borrows a random card from one of them for a minute
- Crouching hides your name and health bar 🥷

### Changes 🛠️
- Cero's charge sound is a bit faster

<br><sub>2026-10-13</sub>

## 1.26.1 - 💊💊💊

### Added ✅
- New emote: Chess ♟️
- Boss bar fades out when the boss dies
- New sprint animations for Bo Staff and Stark Axe

### Changes 🛠️
- Blood Chain can't be feinted anymore
- Decreased Blood Chain hop (14 -> 13)
- A missed Blood Chain costs the full cooldown now (2s -> 12s)
- Decreased Six Eyes knockdown recovery multiplier (3x -> 2x)
- Something changed in Boulder Kick
  - Air doesn't know what changed either 💀

<br><sub>2026-10-11</sub>

## 1.26.0 - A Sock Of A Pond

### Added ✅
- New light ability: Healing
- New wind ability: Maelstrom
  - VFX WIP
- New mind/dark card: Mana Eater
- New WIP weapons
  - New sword: Scimitar
  - New greataxe: Stark Axe
  - New rapier: Sumiya Needle
- Jolt Kick now stuns you if blocked
- Quake now breaks stuff
- Umbrage will now come back if dodged

### Changes 🛠️
- Fixed Bastar bugs and VFX
- Increased Dropkick damage (18 -> 20)
- Decreased Dropkick knockback
- Adjusted Dropkick code and VFX
- Fire Stab can be used twice again
  - It must have been bugged or something idk
- Decreased Full Blue mana cost (20 -> 10)
- Decreased Harvest hitbox duration (0.2s -> 0.12s)
- Increased Harvest cooldown (6s -> 8s)
- Increased Harvest dash velocity
- Secret Meteor changes
- Increased Callus damage mitigation (-20% -> -30%)
- Increased Greedbreaker damage buff (+20% -> +30%)
- Adjusted Oblitar M1 hitbox offset (+0.5 studs Z)
- Katana heavy changes
- Increased Sword aerial attack wind up (0.42 -> 0.44)
- Decreased Sword M1 damage (13 -> 12.5)

<br><sub>2026-10-04</sub>

## 1.25.0 - Big Balance

### Added ✅
- New dexterity/fortitude card: Sure Footing
- Added Canine requirement (3 lht)
- Added Slayer requirement (4 hvy)
- Added Mace requirement (6 hvy)
- Added Claymore requirement (6 med)
- Added Katana requirement (4 med)

### Changes 🛠️
- Increased Drop Kick damage (18 -> 20)
- Decreased Drop Kick posture damage multiplier (2.5x -> 2x)
- Increased Drop Kick wind up (0.54s -> 0.6s)
- Increased Drop Kick endlag (0.4s -> 0.5s)
- Drop Kick no longer applies knockback when blocked
- Adjusted Drop Kick VFX
- Decreased Imbue Mana mana cost (20 -> 10)
- Increased Meteor mana cost (30 -> 40)
- Increased Meteor cooldown (30s -> 40s)
- Increased Paper Bomb mana cost (0* -> 20)
  - It looks like 0 but Air said it's 10 so idk
- Six Eyes hp thing
- Fist heavy doing 20 dmg 💀💀☠️☠️ (same as executer btw) -> 17 😁
- Cleaned code

<br><sub>2026-10-04</sub>

## 1.24.1 - Baby Balance

### Changes 🛠️
- Decreased Barrage parry window (0.3s -> 0.2s)
- Increased Inverse Red wind up (0.5s -> 0.6s)
- Increased Quake parry window (0.16s -> 0.2s)
- Decreased Quake knockback
- Increased Bloodletting heal multiplier (2x -> 3x)
- Decreased Six Eyes knockdown recovery multiplier (4x -> 3x)
- Decreased Six Eyes RCT multiplier (4x -> 3x)
- Decreased Six Eyes mana discount (50% cost -> 75% cost)
- Increased Many Handed max weapons (+1 -> +2)

<br><sub>2026-10-04</sub>

## 1.24.0 - Quake

### Added ✅
- New strength ability: Quake
  - Strongest Left >:)

### Changes 🛠️
- Decreased Armor mana cost (60 -> 40)
- Increased Armor cooldown (40s -> 60s)
- Increased Meteor damage (26 -> 50)
- Increased Meteor stun duration (0.8s -> 1s)
- Decreased Meteor dodge window (-0.1 -> -0.2)
  - Still don't know what dodge window is please Air I need this
- Increased Meteor range
- Increased Meteor knockback
- Increased Meteor height thing (170 studs -> 200 studs)
- Increased Meteor cooldown (20s -> 30s)
- Fixed RPG lock on VFX
- Air combos only continue on hits less than 15 studs away instead of infinite distance

<br><sub>2026-10-03</sub>

## 1.23.3 - More New Things

### Added ✅
- New earth ability: Meteor
- New aim lock system for moves like Meteor

<br><sub>2026-10-02</sub>

## 1.23.2 - More New Things

### Added ✅
- New mind/creation/weapon ability: Imbue Mana
- New dark ability: Umbrage

### Changes 🛠️
- Increased Armor mana cost (40 -> 60)

<br><sub>2026-10-01</sub>

## 1.23.1 - Mana Poisoning

### Added ✅
- Health, mana, status effects, and character position now save
- New status effect: Mana poisoning
- Mana poisoning and Saringan recolor mana bar

### Changes 🛠️
- Increased Armor duration (30s -> 60s)
- Fist is the default weapon if you cannot wield anything

<br><sub>2026-10-01</sub>

## 1.23.0 - Cool New Thing

### Added ✅
- New fortitude card: Callus
- New lightning card: Surge
- New weapon card: Greedbreaker
- Yellow lightning attacks do static damage
- Added barebones status effect UI

### Changes 🛠️
- Fixed status effect application

<br><sub>2026-10-01</sub>

## 1.22.2 - Better Mobile Support

### Changes 🛠️
- Decreased Burning Resolve damage buff (15% base, 20% with Azure Flames -> 10% base, 15% with Azure Flames)
- Increased Burning Resolve walkspeed buff (2 -> 4)
- Mobile support is better now

<br><sub>2026-09-30</sub>

## 1.22.1 - Burning Resolved

### Added ✅
- En now has All For One so watch out

### Changes 🛠️
- Decreased Burning Resolve tick burn damage (1 -> 0.5)
- Burning Resolve now gives a +15% damage buff or +20% if player also has Azure Flames
- Burning Resolve gives +2 walkspeed when active
- Changed Harvest VFX

<br><sub>2026-09-30</sub>

## 1.22.0 - I'm Playing Risk Of Rain 2

### Added ✅
- New flame/fortitude ability: Burning Resolve
- New flame/mind card: Azure Flames
- New mind/fortitude card: Willpower
- Bo Staff heavy attack now has procedural animation on the throw

### Changes 🛠️
- Increased Full Blue mana drain
- Increased Hollow Purple mana cost
- Increased Inverse Red mana cost
- Decreased Paper Bomb damage (10 -> 8)
- Increased time between Paper Bomb explosions (0.1s -> 0.2s)
- Decreased Charisma cut (0.15s -> 0.1s)
- Decreased Mana Pores requirement (4 mnd -> 2 mnd)
- Adjusted Emperor Flame (10 flm -> 9 flm, 1 str)
- Six Eyes now makes abilities cost half as much
  - why this is the most stupid thing ever 😡😡😡
- Cleaned up code

<br><sub>2026-09-28</sub>

## 1.21.2 - Test Batch

### Added ✅
- Using Saringan now applies 10 bleed to self

### Changes 🛠️
- Drop Kick has a later hitbox or something
  - Air said it
- Decreased Drop Kick knockback
- Burst also has a later hitbox
  - Air said it too

<br><sub>2026-09-27</sub>

## 1.21.1 - Clean Up

### Changes 🛠️
- Cleaned up code
  - Simple cards are now one liners in the registry rather than having their own file
  - There was a whole lot of stuff but I didn't want to read all of it so good luck

### Removed ❌
- Removed Earth Shot
- Removed test abilities/cards

<br><sub>2026-09-27</sub>

## 1.21.0 - Ok

### Added ✅
- New ice ability: Mass Freeze
- New mind card: Charisma
- Ice shards is good now
- Paper Bomb is now sticky
- Blocking Divide not send you up anymore

### Changes 🛠️
- Increased Divide posture multiplier (3x -> 3.5x)
- Increased Huozai mana cost (0 -> 40)
- Huozai not super destruction
- Inverse Red Thing
- Increased Streak destruction
- Increased Deep Wound extend duration (4s -> 8s)
- A bunch of tiny move changes
- Ice move requirements changed

<br><sub>2026-09-26</sub>

## 1.20.0 - The Limit As X Approaches Negative One From The Right Side

### Added ✅
- New wind ability: Wind Slash
- New medium weapon: Sword
- Whiffing multiple attacks in a row now stacks the "anti airswing slow modifier"
- Felled objects are now able to be destroyed (such as cutting a felled tree)

### Changes 🛠️
- Decreased Freeze endlag (0.2s -> 0.1s)
- Decreased Claymore M1 hitbox size (-1.5 studs)
- Adjusted Claymore M1 hitbox offset (+0.5 studs Z)
- Decreased Katana M1 hitbox size (-0.5 studs)
- Cleaned up code

<br><sub>2026-09-24</sub>

## 1.19.2 - Yin And Yang

### Added ✅
- New dark card: Dispel
- New light card: Purity

<br><sub>2026-09-22</sub>

## 1.19.1 - "La Peace Green"

### Added ✅
- New stat: Light
- Tentacles now has a 0.5s wind up

### Changes 🛠️
- Decreased Flame Dance tick damage (5 -> 4)
- Increased Harvest dash velocity
- Increased Tentacles tick damage (2 -> 3)
- Decreased Tentacles parry window (0.3s -> 0.14s)
- Decreased Tentacles total ticks (19 -> 12)
- Increased Tentacles pull force
- Decreased Tentacles endlag (0.3s -> 0.1s)
- Changed Blight requirement (2 crt, 1 flm -> 1 lgt)
- Changed Zoltraak requirement (7 mnd -> 4 lgt)
- Fixed debris lag
- Fixed damage tagging

<br><sub>2026-09-22</sub>

## 1.19.0 - Tentacles

> Note: Now that stats exist, ability, card, and weapon additions will have their stat/element specified.

### Added ✅
- New stat: Dark
- New dark ability: Tentacles
- Harvest now has a 0.3s endlag on miss
- Quick Step now has a dodge budget of 40 damage
- Claymore heavy attack now has an endlag of 0.2s

### Changes 🛠️
- Increased Freeze posture damage multiplier (3x -> 4x)
- Decreased Freeze dodge window (-0.1s*)
  - I don't know what the dodge window is
- Decreased Freeze endlag (0.3s -> 0.2s)
- Decreased Harvest dash velocity
- Decreased Prediction duration (0.6s -> 0.5s)
- Decreased Stronger Left posture damage multiplier (4x -> 3x)
- Increased Saringan requirement (8 mnd -> 10 mnd)
- Decreased Emperor Flame burn tick damage (3 -> 2)
- Decreased Quick Step regrant window (0.6s -> 0.5s)
- Increased Claymore heavy attack miss endlag (0.25s -> 0.3s)

### Removed ❌
- Removed yellow coloring around some cards signifying "ULTIMATE" tiers

<br><sub>2026-09-19</sub>

## 1.18.5 - Limestone Type Patch

### Changes 🛠️
- Decreased Divide launch damage (10 -> 8)
- Increased Lion Fall endlag (0.6s -> 0.7s)
- Decreased Prediction duration (0.7s -> 0.6s)
- Increased Streak wind up (0.62s -> 0.7s)
- Streak endlag changed from 0.28s
  - If landed, endlag is 0.26s
  - If missed, endlag is 0.4s
- Changed Clap requirement (5 str -> 5 mnd)
- Changed Cero requirement (6 mnd -> 4 drk)
- Cleaned up code

### Removed ❌
- Removed yellow coloring around some cards signifying "ULTIMATE" tiers

<br><sub>2026-09-18</sub>

## 1.18.4 - Egyptian Melody Type Patch

### Added ✅
- New Ability: Harvest

### Changes 🛠️
- Cleaned up code
- Saringan mana cost decreased (50 -> 40)
- Buffed some multi-hit attacks
- Increased Bolt Punch dash velocity
- Increased Canine heavy attack damage (18 -> 28)
- Decreased Vise heavy attack slam damage (16 -> 14)

### Removed ❌
- Removed Inverse Red true stun

<br><sub>2026-09-17</sub>

## 1.18.3 - The Two Lines Of Code

### Removed ❌
- Removed the two lines in the Mace heavy attack code that set walkspeed to 150 and sat player if feinting Mace heavy attack midway

<br><sub>2026-09-14</sub>

## 1.18.2 - Mini Emperor Flame Patch 2

### Changes 🛠️
- Reduced Emperor Flame stun duration (1s -> 0.2s)
- Reduced Emperor Flame posture damage multiplier (2x -> 1x)
- Increased Emperor Flame requirement (8 flm -> 10 flm)
- Increased Katana charged heavy attack stun (0.05s -> 0.1s)

<br><sub>2026-09-13</sub>

## 1.18.1 - Mini Emperor Flame Patch

### Changes 🛠️
- Reduced Emperor Flame damage (12 -> 6)

<br><sub>2026-09-13</sub>

## 1.18.0 - One Of THE WORST Additions To ROWA 2

### Added ✅
- New card: Saringan
- New card: Emperor Flame
- Oblitar heavy attack now has a 0.4s endlag on miss
- Feinting Mace heavy attack during the attack sits player

### Changes 🛠️
- Adjusted RPG knockback
- Increased Frontliner max posture cut (15 -> 20)
- Fixed legacy parry issue
- Reduced Oblitar heavy attack damage (34 -> 30)

### Removed ❌
- Reverted Barrage parry cooldown multiplier (0.5x -> 1x)
- Reverted Bo Staff parry cooldown multiplier (0.5x -> 1x)
- Reverted Katana parry cooldown multiplier (0.5x -> 1x)

<br><sub>2026-09-13</sub>

## 1.17.3 - Multi-hit Patch

### Added ✅
- Multi-hit moves are now easier to parry after being stunned by them
  - Decreased Barrage parry cooldown multiplier (1x -> 0.5x)
  - Decreased Bo Staff parry cooldown multiplier (1x -> 0.5x)
  - Decreased Katana parry cooldown multiplier (1x -> 0.5x)
- Side guns now have an attack indicator

### Changes 🛠️
- Changed Power Strike requirement (2 med -> 2 med OR 2 lht)
- Changed Piercing Stab requirement (2 med -> 4 med OR 2 lht)
- Changed Rend requirement (5 str -> 4 hvy)
- Changed Blight requirement (2 crt, 2 flm -> 2 crt, 1 flm)
- Changed Divide requirement (4 str -> 2 str, 2 mnd)
- Adjusted Oblitar VFX
- Fixed Nick's Amplifier

<br><sub>2026-09-12</sub>

## 1.17.2 - Second Baby Patch

### Changes 🛠️
- Piano now has encyclopedia
- Piano uses different notes per note by the way
- Decreased Frenzied Form posture relief percentage (100% -> 50%)
- Increased Frenzied Form max posture relief (10 -> 15)
- Changed Quick Step requirement (6 dex -> 8 dex)
- Updated card descriptions

<br><sub>2026-09-10</sub>

## 1.17.1 - Tiny Little Baby Patch

### Changes 🛠️
- Increased Frenzied Form posture relief percentage (20% -> 100%)

<br><sub>2026-09-09</sub>

## 1.17.0 - Lightninja

### Added ✅
- New stat: Lightning
- New card: Adrenaline
- New card: Bloodletting
- New card: Composure
- New card: Counterweight
- New card: Deep Wound
- New card: First Instinct
- New card: Piercing Chill
- New card: Rending Blow
- New card: Second Wind
- New side weapon: Shield
- New side weapon: Side Gun
- New side weapon: Side Shotgun
- Added edit emotes button to emote menu
- Refined character menu

### Changes 🛠️
- Decreased Frontliner damage multiplier (2x -> 1.5x)
- Decreased Haki damage buff (+0.15x -> +0.1x)

<br><sub>2026-09-08</sub>

## 1.16.0 - Cardcardcardcardcardcardcardcardcard

### Added ✅
- New card: Fortitude
- New card: Frenzied Form
- New card: Frontliner
- New card: Haki
- New card: Mana Pores
- New card: Many Handed
- New card: Quick Step
- New card: Six Eyes
- New card: Splinter Guard
- Added more level up indicators

### Changes 🛠️
- Toshi Counter and Lion Fall are now mutually exclusive
- Stronger left now replaces Strong Left
- Inverse Red, Full Blue, and Hollow Purple now all require Six Eyes

<br><sub>2026-09-08</sub>

## 1.15.1 - Banana

### Added ✅
- Banana
- Items can now stack in inventory

### Changes 🛠️
- Increased Drop Kick cooldown (10s -> 14s)
- Increased Huozai tick damage (5 -> 6)
- Decreased Storm Up force duration or something like that
- Decreased Tendrils hold duration (1.1s -> 1s)
- Increased Tendrils true stun (1.1s -> 1.2s)
- Adjusted ping compensation
- Adjusted Rapier heavy attack movement
- Cleaned code or something

<br><sub>2026-09-06</sub>

## 1.15.0 - Evil Air Strike Back

### Added ✅
- Added Lion Fall wind up (0.1s)
- Added Toshi Counter wind up (0.1s)
- Added Prediction wind up (0.1s)

### Changes 🛠️
- Updated ability requirements
- Reduced Lion Fall damage (20 -> 18)
- Reduced Lion Fall stance duration (0.6s -> 0.4s)
- Increased Tendrils true stun duration (1s -> 1.1s)
  - Necessary in order to prevent countering the tendril break
- Reduced Hollow Purple damage (90 -> 70)
- Reduced Hollow Purple projectile speed
- Reduced Drop Kick hop force
- Increased Katana charged heavy attack cooldown (8s -> 10s)
- Decreased Katana charged heavy attack stun (0.2s -> 0.05s)
  - The stun duration was greater than the time between hits, making it impossible to parry after getting hit once
- Decreased Bolt Punch dash velocity
- Decreased Drop Kick posture damage multiplier (3x -> 2.5x)
- Increased Drop Kick parry window (0.16s -> 0.2s)
- Decreased Drop Kick damage (20 -> 18)
- CUT HUOZAI DAMAGE IN HALF 🔪🩸
- Increased Clap cooldown (6s -> 10s)
- Decreased Full Blue posture damage multiplier (1x -> 0.25x)
- Decreased Full Blue tick damage (4 -> 3)

<br><sub>2026-08-31</sub>

## 1.14.3 - Knock Knock

### Added ✅
- Players now get knocked instead of death

### Changes 🛠️
- Increased Barrage damage (3 -> 4 per hit)
- Drop Kick cannot be used for 0.4s after stun
- Drop Kick cannot be used for 0.4s after blocked
- Increased Fire Stab cooldown (10s -> 12s)
- Lion Fall now consumes 20 mana on use
- Increased Lion Fall endlag (0.5s -> 0.6s)
- Increased Power Strike hitbox (+1 stud)
- Prediction now consumes 20 mana on use
- Increased Prediction endlag (0.3s -> 0.6s)
- Storm Up cannot be used for 0.4s after stun
- Storm Up cannot be used for 0.4s after blocked
- ToshiCounter now consumes 20 mana on use
- Blood Chain cannot be used for 0.4s after stun
- Blood Chain cannot be used for 0.4s after blocked

<br><sub>2026-08-28</sub>

## 1.14.2 - Emote Selection

### Added ✅
- Emotes can be swapped by holding click on an emote and then picking the desired emote from the list that appears
- New emote: Piano
- New emote: Scary

<br><sub>2026-08-27</sub>

## 1.14.1 - Not Light

### Added ✅
- New card: Strength

### Changes 🛠️
- Increased ability feint cooldown (2s -> 3s)
- Missing Drop Kick now has an endlag of 0.4s
- Fixed Prediction grab bug
- Increased Canine wind up (0.36s -> 0.38s)
- Increased Dagger wind up (0.36s -> 0.38s)
- Increased Fist wind up (0.36s -> 0.38s)
- Increased Rah wind up (0.39s -> 0.4s)
- Increased Vise wind up (0.36s -> 0.38s)
- Increased Rapier wind up (0.38s -> 0.4s)

<br><sub>2026-08-26</sub>

## 1.14.0 - Progression Progression

### Added ✅
- Implemented base progression
  - System is not final and needs polishing
  - Max level is currently 30 for testing
  - Abilities now have specific stat requirements depending on the type of ability
    - Requirements are subject to change in the future
  - Each level you receive a hand of five cards
  - Each card hand can be rerolled infinite times

<br><sub>2026-08-25</sub>

## 1.13.2 - Cool down, Cooldown

### Added ✅
- Some moves now have a cooldown upon feint
  - Feinting Tendrils has a 4 second cooldown
  - Feinting Oblitar heavy attack puts it on cooldown (6 seconds)

### Changes 🛠️
- Decreased Bolt Punch posture damage multiplier (3x -> 2x)
- Increased Bolt Punch parry window (0.16s -> 0.2s)
- Decreased Cero damage (32 -> 30)
- Adjusted Full Blue mana drain
- Fixed phantom Full Blue bug
- Increased Rend parry window (0.16s -> 0.2s)
- Increased Smash smash damage (15 -> 20)
- Zoltraak whiff cooldown increased (1s -> 6s)
- Oblitar heavy attack cooldown increased (5s -> 6s)
- Slayer now has an aerial attack cooldown of 2 seconds
- Decreased Claymore heavy attack damage (36 -> 30)
- Increased Katana charged heavy attack parry window (0.5s -> 0.6s)
- Debloated code

<br><sub>2026-08-25</sub>

## 1.13.1 - Slayer Slayer

### Changes 🛠️
- Increased Executer heavy attack damage (18 -> 20)
- Decreased Slayer grind ticks (13 -> 10)
- Decreased Slayer heavy attack damage (53 -> 36)
- Increased Slayer heavy attack cooldown (8s -> 10s)
- Decreased Smash smash damage (30 -> 15)

<br><sub>2026-08-24</sub>

## 1.13.0 - Sneaky Sneaky

### Added ✅
- Weapons are now items in their base form and require certain stats in order to be equipped
  - Two weapons can be equipped at a time for thee sake of testing
  - Weapon requirements are low now for the sake of testing

### Changes 🛠️
- Decreased mana regeneration rate
- Decreased Bastar damage (40 -> 28)
- Increased Blight travel time (0.4s -> 0.6s)
- Removed Blight wind up
- Blight can now hit player who cast it
- Decreased Blood Chain damage (10 -> 8)
- Decreased Blood Chain posture damage multiplier (4x -> 3x)
- Decreased Bolt Punch damage (24 -> 20)
- Adjusted Bolt Punch VFX
- Increased Bolt Punch wind up (0.42s -> 0.5s)
- Adjusted Boulder Kick VFX
- Adjusted Full Blue mana drain
- Decreased Ice Bash damage (19 -> 18)
- Negated Ice Beam posture damage
  - Knockback still applies posture
- Adjusted Ice Shards VFX
- Decreased Lightning damage (18 -> 16)
- Decreased Paper Bomb damage (12 -> 10)
- Increased Rend stun duration (1s -> 1.2s)
- Increased Rend hitbox (+2 studs X and Z)
- Decreased Smash damage (40 -> 30)
- Decreased Stone Ball damage (20 -> 18)
- Decreased Storm Up damage (19 -> 18)
- Decreased Streak damage (26 -> 24)
- Decreased Tendrils grab damage (10 -> 8)
- Decreased Tendrils break damage (28 -> 20)
- Decreased Zoltraak damage (9 -> 8)
- Decreased Zoltraak posture damage multiplier (2x -> 1x)
- Decreased Slayer M1 posture damage multiplier (1.5x -> 1x)
- Decreased Slayer M1 parry window (0.2s -> 0.17s)
- Increased Slayer heavy attack catch parry window (0.14s -> 0.2s)
- Increased Slayer heavy attack slam damage (6 -> 10)
- Increased Slayer heavy attack slam stun (0.7s -> 1s)
- Increased Slayer heavy attack slam posture damage multiplier (4x -> 6x)
- Decreased Slayer aerial M1 damage (18 -> 14)
- Debloated code

<br><sub>2026-08-24</sub>

## 1.12.2 - Combatant Combat

### Added ✅
- Added a UI that shows when player is in combat and how long left until they escape combat
- Attempting to use an ability with insufficient mana now plays a sound and shows how much mana is needed to cast the ability

### Changes 🛠️
- Fixed mana system desyncing and lazy state
- Killing a player now gives different amounts of exp depending on their level
- Debloated code
- Added Armor slowness
- Smash uppercut now counts as a heavy attack rather than a light attack
- Adjusted Smash knockback
- Vise heavy attack hitbox reduced (-2 studs Z)

<br><sub>2026-08-22</sub>

## 1.12.1 - The Great Balancing's Lesser Known Younger Brother

### Changes 🛠️
- Removed magic number that was moving all the wind ups back by 0.08s
  - Ability wind ups decreased by 0.08s to keep stuff the same
  - Everything feels the same but wind ups are accurate now
- Dodge window changes are now functional (they weren't before)
- Added true stun to Divide because it wasn't there
- Adjusted Divide VFX
- Decreased Drop Kick dive force
- Increased Drop Kick max dive distance
- Fixed Drop Kick hit detection issues
- Added Drop Kick impact hitbox
- Huozai now only burns each victim one time
- Lightning posture damage multiplier increased (1x -> 2x)
- Smash damage increased (34 -> 40)
- Spear heavy ported from ROWA

<br><sub>2026-08-21</sub>

## 1.12.0 - The Great Balancing

> Note: Hitboxes changes are more specific now.

### Changes 🛠️
- Added true stun during all grabs except Slayer crit (for some reason)
- Fixed zombie state on suicide and any healing that came with it
- Increased Bastar parry window (0.16s -> 0.2s)
- Increased Bastar wind up (0.18s -> 0.2s)
- Increased Blight travel time (0.3s -> 0.4s)
- Increased Blood Chain stun duration (0.8s -> 1s)
- Increased Blood Chain parry window (0.1s -> 0.2s)
- Decreased how far Blood Chain sends you back
- Bolt Punch hitbox increased (+1 stud X and Y)
- Burst first hit damage type changed (fire -> fire and burst)
- Adjusted Burst exposion knockback
- Decreased Cero damage (38 -> 32)
- Increased Cero parry window (0.16s -> 0.2s)
- Divide hitbox increased (+0.5 studs X and Y, +1.5 Z)
- Drop Kick damage decreased (26 -> 20)
- Increased Freeze hitbox (+2 studs)
- Increased Ice Bash parry window (0.16s -> 0.2s)
- Decreased Ice Slash damage (12 -> 10)
- Increased Ice Slash parry window (0.16s -> 0.2s)
- Decreased Inverse Red damage (24 -> 20)
- Inverse Red explodes on body if it hits player
- Inverse Red deflects on parry
- Decreased Jolt Kick damage (19 -> 16)
- Increased Jolt Kick hitbox (+1 stud X and Y)
- Decreased Jolt Kick knockback
- Decreased Lightning damage (19 -> 18)
- Decreased Lightning posture damage multiplier (2x -> 1x)
- Decreased Bastar parry window (0.16s -> 0.1s)
- Increased Paper Bomb damage (10 -> 12)
- Increased Paper Bomb parry window (-10.20s -> 0.4s)
- Increased Piercing Stab parry window (0.1s -> 0.2s)
- Decreased Power Strike damage (13 -> 10)
- Decreased Power Strike posture damage multiplier (2x -> 1x)
- Increased Power Strike parry window (0.1s -> 0.14s)
- Prediction duration extends when hit
- You can now hit yourself with RPG
- Decreased Rend damage (22 -> 14)
- Decreased Rend posture damage multiplier (3x -> 2x)
- Increased Rend stun duration (0.8s -> 1s)
- Increased Rend hitbox (+2 studs)
- Decreased Stone Ball damage (26 -> 20)
- Decreased Storm Up posture damage multiplier (2x -> 1x)
- Increased Stronger Left damage (33 -> 40)
- Increased Tendrils parry window (0.16s -> 0.2s)
- Decreased Tendrils break damage (32 -> 28)
- Decreased Zoltraak damage (10 -> 9)
- Decreased Oblitar M1 damage (16 -> 14)
- Decreased Oblitar heavy attack damage (40 -> 34)
- Decreased Slayer heavy attack knockback
- Fixed Slayer still showing when unequipped

<br><sub>2026-08-21</sub>

## 1.11.0 - ROWA 2 Is Coming Back?

### Added ✅
- New weapon: Oblitar
- New weapon: Slayer

### Changes 🛠️
- Fixed moves that had issues after the port again
- Players spawn with a set of randomized moves per slot
  - This is temporary until base progression is added

<br><sub>2026-08-20</sub>

## 1.10.0 - THE ROWAPOCALPYSE

### Added ✅
- New ability: Hollow Purple

### Changes 🛠️
- Cooldown now only shows seconds rather than decimals
- Changed sound on Fire Stab
- Fixed moves that had issues after the port again

<br><sub>2026-08-20</sub>

## 1.9.0 - It's Over For ROWA 2

### Added ✅
- Ported even more abilities from ROWA
  - New ability: Armor
  - New ability: Boulder Kick
  - New ability: Full Blue
  - New ability: Inverse Red

### Changes 🛠️
- Fixed moves that had issues after the port again
- Improved projectile system

<br><sub>2026-08-19</sub>

## 1.8.1 - It's The Small Things That Count

### Added ✅
- New commands (but it's a secret 🤫)

### Changes 🛠️
- The X button in the settings works now
- Inventory patch thing

<br><sub>2026-08-18</sub>

## 1.8.0 - Port ROWA 3

> Note: Air ported the entire StarterGui folder to the repository this update.

### Added ✅
- New ability: Freeze
- New ability: Prediction
- Inventory now has Minecraft-esque mechanics
  - Shift-clicking quickly transfers the target item between inventory and hotbar
  - Pressing a hotkey while hovering over the target item switches it with the item in the pressed hotkey slot
- Touch screen users get an inventory topbar icon
- Cooldowns now display in the hotbar above the ability used rather than the generic cooldowns on the left

### Changes 🛠️
- Fixed moves that had issues after the port
- True stun stuff

<br><sub>2026-08-18</sub>

## 1.7.0 - Port ROWA 2

### Added ✅
- More abilities ported from ROWA
  - New ability: Bastar(d)
  - New ability: Blood Chain
  - New ability: Burst
  - New ability: Divide
  - New ability: Drop Kick
  - New ability: Ice Shards
  - New ability: Ice Slash
  - New ability: Lion Fall
  - New ability: Paper Bomb
  - New ability: RPG
  - New ability: Smash
  - New ability: Stone Ball
  - New ability: Streak

### Changes 🛠️
- Fixed moves that had issues after the port

<br><sub>2026-08-18</sub>

## 1.6.0 - Port ROWA

> Note: This update I changed the version structuring a whole lot. Nobody will know though. 🤫

### Added ✅
- New abilities ported from ROWA
  - New ability: Blight (Blinding Light)
  - New ability: Bolt Punch
  - New ability: Cero
  - New ability: Flame Dance
  - New ability: Huozi
  - New ability: Ice Bash
  - New ability: Ice Beam
  - New ability: Jolt Kick
  - New ability: Lightning
  - New ability: Piercing Stab
  - New ability: Power Strike
  - New ability: Rend
  - New ability: Storm Up
  - New ability: Stronger Left
  - New ability: Tendrils
  - New ability: Zoltraak
- Settings has a slot tab that displays slot and player statistics
- You can now make slots

### Changes 🛠️
- Axe name changed to Stark Axe
- Barrage damage increased (2.5 -> 3 per hit)
- Glider TP bug fixed

<br><sub>2026-08-17</sub>

## 1.5.3 - What To Name This Version? Gubby Glider

### Changes 🛠️
- Barrage can now be parried mid stun
- Glider physics fixed
- Added unique Axe M1s

<br><sub>2026-08-16</sub>

## 1.5.2 - Hyperarmor Hotfix

### Changes 🛠️
- Hyperarmor math changed

<br><sub>2026-08-10</sub>

## 1.5.1 - Hyperarmor Patch

### Changes 🛠️
- Hyperarmor is now applied to the end of heavy weapon M1s rather than the start to prevent annoying wakeup interactions
- Fixed rare infinite slide bug
- Ingame changelog now correctly shows markdown (it's readable)

<br><sub>2026-08-10</sub>

## 1.5.0 - The Birth Of Hyperarmor

### Added ✅
- Heavy weapons now have hyperarmor at the start of an M1
  - The duration of said hyperarmor is determined by the wind up length of the M1

### Changes 🛠️
- Barrage wind up decreased (0.6s -> 0.5s)

<br><sub>2026-08-08</sub>

## 1.4.1 - The Refactoring
### Added ✅
- Added VFX for Axe heavy attack
- Debug stuff for development

### Changes 🛠️
- Hitbox refactor thing; hits are entities now
- Speed boosts are stronger
- Some sneaky client and server changes because of the refactor that I don't understand

<br><sub>2026-08-07</sub>

## 1.4.0 - The Two Month Wait
### Added ✅
- New ability: Fulminate

### Changes 🛠️
- Fire Stab burn damage decreased (6 -> 3)
- Blaze is now limited
- Sprint speed increased (12 -> 14)
- Cannot dash for 0.3s after attacking
- Cannot dash for 0.1s after a feint
- Fixed nasty hitbox bug
- Axe heavy attack movement no longer sends you back I think
- Hammer heavy attack hitbox reduced (-2 studs)
- Claymore M1 hitbox reduced (-0.5 studs)

<br><sub>2026-07-25</sub>

## 1.3.4 - Status Effects
### Added ✅
- Implemented base status effects class for entities
- Fire Stab now applies burn status
- Dagger crit now has an indicator

<br><sub>2026-05-28</sub>

## 1.3.3 - Base Progression
### Added ✅
- Added weapon and elemental stats serverside base
- Leveling up gives stat points
- Points can be allocated
- UI displays stats

### Changes 🛠️
- Tree M1s do more knockback
- Tree heavy attack damage increased (32 > 50)
- Tree heavy attack posture damage increased (x5)

<br><sub>2026-05-24</sub>

## 1.3.2 - More Refactoring
### Added ✅
- Safer and better fast replication during combat or whatever that means
- Slight client side prediction to mitigate unnoticeable loss

### Changes 🛠️
- Parry is cancelled on dash
  - Parrying against Barrage, charged Katana heavy attack, or any multi-hit moves will cancel parry upon dodging away so good luck
- Fist heavy attack movement force increased by 10%

<br><sub>2026-05-24</sub>

## 1.3.1 - Progression Preparation
### Added ✅
- More admin commands: /giveexp, /wipeslot
- Updated UI to include EXP and level

### Changes 🛠️
- Dagger heavy attack range decreased (-1 stud)
- Dagger heavy attack damage increased (5 -> 6)
- Refactored more stuff in preparation for progression

<br><sub>2026-05-21</sub>

## 1.3.0 - Dagger? I Barely Know Her!
### Added ✅
- Slide jump has momentum now
- New weapon: Dagger (from ROWA)

### Changes 🛠️
- Barrage stun increased (0.5s -> 0.6s)
- Rapier heavy attack endlag decreased (0.4s -> 0.2s)

<br><sub>2026-05-12</sub>

## 1.2.0 - ROWA 2 Might Be Back
### Added ✅
- New ability: Earth Shot

### Changes 🛠️
- Longsword heavy attack VFX changed
- Vaulted Longsword (LOL)
- Refactored destruction

<br><sub>2026-05-10</sub>

## 1.1.5 - Some Small Changes
### Changes 🛠️
- Mace heavy attack damage decreased (24 -> 20)
- Spear M1 damage decreased (13 -> 12)
- Bo Staff flourish end damage decreased (9 -> 6)
- Bo Staff heavy attack end damage decreased (9 -> 6)
- Unvaulted Longsword
- Fixed memory leak from Speed On Parry card
- Attacking while dashing now cancels dash

<br><sub>2026-04-08</sub>

## 1.1.4 - Grabbing Guts
### Changes 🛠️
- Rah heavy attack hitbox reduced (-0.5 studs)
- Vise heavy attack hitbox reduced (-0.5 studs)
- Vise heavy attack hitbox offset reduced (-0.5 studs)
- Bo Staff heavy attack hitbox reduced (-0.5 studs)
- Bo Staff M1 hitbox offset reduced (-4.5 studs -> -2.5 studs)

<br><sub>2026-03-25</sub>

## 1.1.3 - ROWA Sunset
### Added ✅
- /time command
- WIP character stat UI

### Changes 🛠️
- Fixed memory leaks
- Slot optimization; Slot data is wiped
  - Wipe is not significant because game has no progression at this point

<br><sub>2026-03-25</sub>

## 1.1.2 - The Much Needed Rah Nerf
### Added ✅
- Barrage now hides arms while punching

### Changes 🛠️
- Rah heavy attack damage decreased (24 -> 20)
- Rah heavy attack cooldown increased (3s -> 4s)

<br><sub>2026-03-23</sub>

## 1.1.1 - Minimal Changes
### Changes 🛠️
- Feinting Fire Stab now puts the move on half cooldown after you use it
  - This is to stop people from feinting > using fire stab > using fire stab again
- ToshiCounter punish window increased (0.5s -> 0.7s)
- Heaven's Equalizer (new player buff) now scales based on number of player's wins instead of being a flat parry window buff
- Rah heavy attack range decreased (3 studs -> 2.5 studs)

<br><sub>2026-03-23</sub>

## 1.1.0 - The Gutter

### Changes 🛠️
- Strong Left parry window increased again (by 0.02s)
- Canine heavy attack damage decreased (20 -> 18)
- Rah heavy attack damage decreased (27 -> 24)
- Rapier M1 hitbox reduced (-0.5 studs)
- Spear M1 hitbox reduced (-1 stud)
- Katana charged heavy attack damage decreased (54 -> 45)
- Barrage has endlag on miss (0.2s)
- Bunny eating animation fixed 🥕

<br><sub>2026-03-22</sub>

## 1.0.1 - Strong Left Too OP

### Added ✅
- New ability: Fire Stab

### Changes 🛠️
- Strong Left is now a bit easier to parry (by 0.02s)

<br><sub>2026-03-21</sub>

## 1.0.0 - The Swap Ends Here

> Note: Although this update is the first in the changelog, ROWA 2 has been updated somewhat consistently since 2025-08-21.

### Changes 🛠️
- Removed ability to unequip weapons during attack
  - This fixes crit cooldown swapping by proxy
- Blocking is now angle and position based
- Barrage stops if parrying victim attacks user

<br><sub>2026-03-20</sub>

[Guidelines]: ./Guidelines.md
[README.md]: ./README.md