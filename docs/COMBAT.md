# COMBAT — how a fight plays
*(index: parent `ServerStorage/README.md`)*

The fight from the player's side: the rules, and why they meet the way they do. Rewritten 2026-11-16 from code; the player truths are from playtests (HumanAI's ProblemSolving / Reads / Kit, where the reasoning lives).
Rules, not rosters: per-weapon numbers are BALANCING.md, authoring WEAPONS.md / ABILITIES.md, footguns GOTCHAS.md. The few game-wide constants are §8, with where each lives.

## 1. Shape
- Health, posture (guard) and mana per fighter. Health and posture regen are too slow to matter mid-fight: budgets, not resources.
- Mana comes from landing weapon hits plus a regen curve that collapses as it fills: abilities are earned by hitting, not waiting.
- Attacking commits you to a windup you can cancel (feint) at a price. Defending is one guard button plus the dash.
- Three weight classes. Heavy is the only one with a class-wide rule (a blocked heavy stuns the blocker).

## 2. The attack button
- What it becomes is read every frame from movement: airborne → arial, slide key → uppercut, sprinting → sprint attack, else m1 (`Core/Inputs`).
- Held inputs repeat every frame: you hold, the gates set the rhythm. A held attack comes out the instant a lock lifts, with no reaction time.
- An m1 string ends in a flourish whose knockback lands the target at about the same distance wherever it was hit from, then a lockout. The string resets when you stop swinging, never on a parry.

## 3. Defence
Resolved in order, first match wins: parry, dodge, block, hit (CLASSES §3 has the resolver).
- GUARD is one button. A press parries if parry is off cooldown (and burns it), holding blocks. Every press locks your attacks a moment, and you can't guard mid-swing.
- PARRY is the first moments after a press. Harder in stun, from behind, against touch players, and by the move's `parryH`. Landing one stuns and attack-locks the attacker, wipes your own stun and lock, refunds the parry (so parries chain) and trades posture (§4). Missing burns it for its cooldown: that gap is the whole risk.
- A parry is a tap: guard holds a moment past the window anyway, and holding costs speed, jump and sprint.
- DODGE is a dash's i-frames, not a button. Moving into the blow widens them, running with it narrows them, and the move's `dodgeH` shifts them. A dashcancel cuts them short.
- A dash also wipes a raised parry and gates guard for longer than its i-frames, so for that beat the i-frames are your whole defence. A guard pressed meanwhile fires when the gate ends, as a parry only if parry is back.
- BLOCK costs posture (§4) and fails from behind or in ragdoll. Empty the bar and the guard BREAKS: true stun, then stun, and the breaking hit still lands.
- Stun stops attacking, not guarding. True stun stops both.

## 4. Hidden rules
Each is two systems meeting.
- KNOCKBACK IS POSTURE: posture damage = `dmg × posMult + knockback^0.8` (`AttackClass:CalculatePostureDmg`), so a flourish pressures guard more than its damage says. The engine's ×5 moves bodies, it is not in the posture.
- GUARD IS A TIMER THE ATTACKER SETS: blocking buys time against low-posture weapons and almost none against high. That is why both exist.
- PARRYING GUTS GUARD, ASYMMETRICALLY: the attacker loses transfer/1.5, the parrier gains transfer/2, transfer being posture damage minus the attacker's `postureGain`. Parry a heavy and any chip breaks them; the parrier's gain is mostly wasted (already near full). `postureGain` softens being parried, heavier classes more.
- FEINTS COST TIME, NOT THE MOVE: your next attack is locked until a fixed time after the feinted swing started, so feinting late is cheap and twitch-feinting is not. The fastest feints show no effect. Weapon feints also block the dash a moment.
- A FAKE IS A FAKE: a feint and a whiff (a swing nobody was in; a dodge isn't a whiff) bait the same parry, so they pay the same. Begun after your own parry, your next hit can't land sooner than a fixed time past it, which is what keeps a read feint punishable: the reader's lock plus the shared uppercut beats it. Anywhere else a whiff costs nothing extra. Abilities are exempt.
- FEINT SPAM INTO BLOCK is halved: hits blocked shortly after the attacker's feint do half posture.
- LANDING FEEDS THE ATTACKER: a landed or blocked hit gives speed and resets both dashes. A fight going one way accelerates, and blocking doesn't slow the attacker.
- TRADES RESET: if a trade stuns both, both stuns collapse to an instant. Trading is the cheapest escape at low guard (it costs health, not guard), unless one side is armoured.
- HYPER ARMOUR: slow m1s armour the committed tail of their windup (numbers: BALANCING). It stops the stun only: damage, knockback and posture still land, and parry and true stun pierce it. It turns a mutual reset into a one-sided stun.
- FLANKING: block from behind fails outright, parry from behind barely suffers. Circling beats a turtle, not a parrier.
- RETREAT IS SLOWER THAN ADVANCE: backpedal is penalised (more right after a stun) and speed boosts don't apply backwards.
- AIR COMBOS ARE GENEROUS: the uppercut lifts both, and any hit landed while both are airborne and close re-extends the float. Weapon boxes grow in the air, abilities' don't. Swimming refuses the handoff.
- HARD KNOCKBACK HUNTS WALLS: past a threshold, a victim who hits geometry eats a free follow-up and a ragdoll. Every flourish clears it, so fighting near walls is a risk.
- KNOCKED DOWN, NOT KILLED: lethal damage leaves you down, unable to act, with a separate pool to finish; you stand when regen carries you back. An execute hit (`Modules/execute`) kills outright. Mechanism: CLASSES 3.5.
- PARRY DIFFICULTY IS WINDUP, NOT `parryH`: a parry must start before the hit, and starting costs reaction plus ping (§8), so the usable slice is `min(window, windup − reaction − ping)`. Fast weapons are parried by prediction, slow ones by reaction; `parryH` only forgives the guess.

## 5. How players actually play
Player truths from playtests; the AI's reasoning and the playtest behind each is HumanAI/ProblemSolving.md THINKING. Loadouts are random per life, so a move is game knowledge (anyone's use teaches it) and a habit is personal.

TIMING
- BELOW REACTION THE ATTACK IS INVISIBLE, ITS TIMING ISN'T: players parry the beat (next = last + their gap), and the beat depends on how the last exchange went.
- TEMPO IS A MOVE: a steady rhythm gets parried. Fast → slow burns an early parry, slow → fast beats a reaction. Players rarely delay an m1; they switch to a move with another timing.
- REACT OR PREDICT: reaction against the time from the first visible thing to the hit. Melee that is the windup; a projectile adds its flight, so even a fast shot is reactable from far.
- A LONG WINDUP IS A WALK-IN: far isn't safe while they can still walk into reach before it lands.
- PARRY LATE: the later the press, the more time to see a feint.

FEINTS
- FEINTS ANSWER PARRIES: after a hit or a block players keep attacking, and feint once they learn you parry the next one, mostly as your parry comes back. Nobody feints someone who won't bite.
- A FEINT HAS A PLACE in their string, and a sharp player spots it by the third time.
- THE FOLLOW-UP IS REAL: a feint is followed at once (delayed, it is easier to react to), and their feint is now on cooldown.
- A READ FEINT IS PUNISHED BY HITTING FIRST: throw a fast move as their pattern starts. Mid-swing they can't guard and their feint is spent; the fake rule (§4) keeps that race winnable. Seeing the other land first, the reader feints out of their own swing.
- FALLING FOR ONE costs your parry for its cooldown: the real follow-up gets blocked, not parried.
- A REAL 50/50 caps any read: answer it with what does best against both.

PARRY EXCHANGES
- AFTER A PARRY IT'S ROCK-PAPER-SCISSORS: the parried side can't attack but can guard. Fast beats waiting, a slow guard breaker beats an early parry, a delay or feint beats an early parry but loses to hitting first. The punish is a read, not a guarantee.
- RIPOSTE: parried, players expect the counter right after and parry it on the parrier's beat. Most dash out instead, blocking till the dash is back.
- A BURNED PARRY IS THE OPENING: most players panic-dash after wasting one, so hit the spent parry rather than feint it, landing after the i-frames while the dash still gates their guard.
- A MISSED PARRY LEAVES YOU LOCKED: the guard press locks your attacks and only a landed parry lifts it. A landed one answers instantly: the counter is buffered (§2).
- STUNNED, YOU CAN'T PUNISH: after their hit you can only not bite. After your block you're free (bar a heavy, §1), so a feint into your block is punishable.

SPACE AND DASH
- SPACING IS THIN: stepping in and out to bait whiffs doesn't work when gap closers cross any gap.
- WAITING IS MOVING: wait a step out of their reach, go in on their whiff, and throw what outranges them meanwhile. A second stare is a standoff: go.
- DASH IS THE CENTRE: the dash-cancel loop (§7). Dodge what you can't parry, dash what would break your guard, and nobody hits a point-blank spammer first: dash it.
- TASTES: parry-first is one style. Dashing in neutral is another, since the i-frames outlast the parry window and beat the hard-to-parry moves.
- ROLL CATCH: anything instant and ranged catches a dash, since guard is gated right after it. Against it, hold block through the dash's end.
- CLOSING ON A ZONER: weave or parry from far, parry then gap-close when near, dash through a shot into an arial in between.

KIT
- KNOCKBACK INTO A GAP CLOSER: a small knockback into a sprint attack, arial or dash-uppercut lands before they reset (BALANCING "Flourish → follow-up").
- A PROJECTILE IS FOR RANGE: nobody throws one point-blank, and nobody fakes one at range (no parry to bait).
- TRUE STUN: drop waiting, rush in, spend it on the hardest thing that lands before it ends, then time one move into the wake-up.
- COUNTERS ARE GUESSES: thrown at a read or a slow, obvious windup, never at a fast swing. Against a raised counter, stop swinging and land as it ends.
- BUFF BEFORE, HEAL AWAY: buffs go on walking up, heals far from danger and only for a wound.
- COOLDOWNS ARE THE BIGGEST GATE: each ability used is a favourite gone for its cooldown.
- HABITS STICK until punished, and players learn the rule before the case ("after I get parried they parry anything").

READING
- WHAT YOU CAN'T READ: armour (seen only when it eats a hit), their posture and mana, the fastest feints. The one cooldown leak is the long backdash (§7).
- Skill is mostly reaction, timing error and how readable your own mixups are (HumanAI SKILL KNOBS).

## 6. Moves
Every weapon draws from the same shapes; the numbers are per weapon (BALANCING.md), authoring is WEAPONS.md.
- M1: the string. The last swing is the flourish.
- HEAVY: bespoke per weapon, on a weapon-set cooldown. Special moves, so outside BALANCING.
- UPPERCUT: shared by every weapon and fast on purpose, the fallback for slow-m1 weapons. Lunges further out of a dash, arial-immune during it.
- ARIAL / SPRINT ATTACK: lunges, never faster than the weapon's m1, refused shortly after a stun or mid-string. The arial shrinks your hurtbox during its windup, the one move that evades as it attacks; the sprint attack is the committed version, more reach and no evasion.
- DOWNSLAM: the flourish while floating, the air-combo ender.

## 7. Movement
- Speed is a stack of modifiers on a base walkspeed: sprint ramps, slide decays with terrain, landed hits boost, guarding / attacking / crouching / swimming / backpedalling cost, roots and true stun zero it, and stun eases back at its end.
- Sprint is a commitment: slow to reach, instantly lost by turning away, attacking, guarding, sliding or stun.
- Slide is terrain-dependent (downhill accelerates), and jumping out converts it into a leap. Standing still turns it into a crouch, which hides your nameplate.
- Parkour (vault, climb, wallslide) hangs off jump: the ways to gain height, and height feeds arials.
- A backdash is shorter, and with dashcancel spent it is a long, committed one. An airborne dash is shorter and stronger but burns dashcancel.
- Dashcancel: a second short dash just after one, refunding it. An attack (or the feint key) in that window triggers one without the movement: dash in, swing, dash again.
- Swimming (below the sea's swell, `Modules/sea`) slows you and disables the air game.

## 8. Game-wide constants
The few numbers every fighter shares. Code is the truth: change it there, then here.

| what | value | where |
|---|---|---|
| parry | window 0.2, cd 1.2, refunded on success | HumObjClient `parryWindow`, HumObj |
| guard press | locks attacks 0.4 (weapon cfg swings ½·(windup − 0.40) sooner, past the parry window, ending the block frames: trial), guards 0.2 past the window | HumObj `ChangeBlocking` / `isBlock`, WepBase `guardLead` |
| parried attacker | stun 0.4 (0.3 on a Heavy row), attack lock 0.4 | `resolveParry` |
| dodge | 0.3 i-frames, 0.16 after a dashcancel, ±0.1 by movement | HumObj `Dash` / `isDodge` |
| after a dash | guard gated 0.3, attacks ~0.2 | HumObj `canBlock` / `canAttack` |
| feint | cd 2 (ability 3), next attack at feinted start + 0.4, unseen under 0.18 | HumObj, `sharedFeintWait` |
| fake after your parry | next hit ≥ 0.98 past it | `sharedFeintWait` FAKE |
| posture | 80, 2/s, break = 1.6 true stun + 1.9 stun | HumObjClient, HumObj `GuardBreak` |
| mana | 100, regen `3·(1−fill)³`, weapon hit +dmg/4 | HumObjClient `manaCurve` |
| health | 0.5/s, knocked at ≤ 5, 20 more to finish | HumObj, HumObjClient `KNOCK_HP` |
| combat tag | 60 per enemy, refreshed by each hit taken | HumObjClient `COMBAT_TTL` |
| wall smash | real force ≥ 60 (authored 12) | `Knockback/knockBreakStuff` |
| reaction | ~0.25 to see, ~0.3–0.45 to choose, + ping | HumanAI SKILL KNOBS |

## 9. Looks like a bug
Decide it is a balance change before fixing.
- Medium has no `postureGain` (commented out), so mediums are punished on parry like lights.
- Parried stun reads the attack row's weight, not the weapon's class: a heavy weapon on Medium rows takes the medium stun.
- One grab heavy clears stun on release with a lowercase `.value`, so that half of the release does nothing.

## 10. What a kill pays out
HumObj/onDeath → ProcessDmgRecord builds ONE `enemyLog` from the victim's dmgRecord (Class/HumObj/damageRecord, entries live 60s, weak keys; fed by resolveHit and HumObj:Damage(amt, source) for DoT; sides' intent per attempt by AttackClass.onAttackReturn), and everything reads that log:
- rating + K/D: onDeath/processRating, FIRST, before the webhook yields (a leaver saves next). novelCombatReview.
- heal: the killers, by `myDmgToEnemy` (health pack, inline).
- death msg: topRecent / topDmg / topFair killer, FireAllClients.
- xp: onDeath/processXp, per contributor; a slotless NPC kill still levels you.

THE DYING THING ANSWERS, ONE SITE DIVIDES. `victim:xpWorth()` is the pot (Combatant contract, inert 0); processXp splits it by damage share and knows nothing else (Progression.md owns what follows). Never put a "what kind of thing died" branch in processXp.
HumObj.xpWorth is the one place that asks "am I player-backed?": player → its slot's lvl, anything else → `.xpLevel` (unset = 0 = worth nothing), so a boss bounty is one line, `humObj.xpLevel = 12`.

THE INVARIANT. A kill pays KILL_LEVELS levels of xp at the VICTIM's level, split by damage share, so an even 1v1 is one level at every level.
- Victim's level, not the killer's: that cancels the curve, so farming the weakest would pay like beating the best, and a corpse can't know its killer anyway.
- Your own level is not in it: punching up can pay several levels, farming down decays by itself. giveExp rolls over as often as the exp covers.
- The curve lives once, plrObjClient/slot.nextLevelXp; processXp calls it with a `{lvl=n}` stub.

Knobs: KILL_LEVELS (HumObj), MIN_SHARE below which you did nothing (processXp). Self-damage is out of the pot; a dead killer is still paid, one with no slot is skipped.
`/s xpdummy` is `dummy` + `xpLevel = 1`. Never fake a plrObj on a dummy: plrObj IS the is-a-player discriminator (ChangeState, FireVFXClient, cards, processRating branch on it), so a fake without a real .Plr misroutes silently and can throw mid-onDeath.
