# BALANCING — findings dump
*(index: parent `ServerStorage/README.md`)*

Scratchpad for weapon balance. Numbers read from code; the rules they feed are COMBAT.md. Roster is `wepList`; unrostered weapons skipped.
Attack numbers are data: a weapon class's `attacks[1]` m1 / `[5]` arial / `[6]` sprint (Spear: its `attack.*`) is the frozen cfg (nil = `defaultAttacks`'), a function = custom. In-game only: loading weapons loads Destruction.
Seconds and studs, at base `atkRate` 1 and `timeScale` 1. charSize ignored (unused). Distances assume ideal physics.
Design: hit count is free; range is paid for in dps. A weapon's arial and sprint windups are never faster than its m1.

## How the numbers read
- `windup` is the hit frame, scaled by `atkRate / timeScale` (higher atkRate = slower).
- `endlag` and the 0.6 flourish lockout are raw `m1last` gates. Held M1 re-fires every Heartbeat, so period = windup + endlag.
- Hyper armour = `windup - 0.46` on the tail of any m1-helper swing, flourish included.
- Anim speed is visual only; it does not move the hit.
- Reach = box front edge from your hurtbox: `|offset.Z| + size.Z/2 + 1` (the +1 is `range + 1`). Add ~2 to touch a target's centre (4-deep hurtbox).
- Lunge = `force*5*T/1.8` (root-relative mover, decays `^0.8` over T).
- Knockback push ≈ `1.12 * kb` (decays over 0.5, mover dies at 0.3). A floor: it dies still at ~45% speed and the slide after scales with kb.

## M1 + flourish
`last` = no override. `basic` = `flourish` cfg override. `custom` = `flourish` function. `→fl` = first click to flourish hit, held; `basic`/`custom` skip the previous swing's endlag.

| id | weapon | n | windup | endlag | armour | anim | reach | flourish | fl windup | fl anim | fl reach | →fl |
|---|---|---|---|---|---|---|---|---|---|---|---|---|
| 1 | Fist | 5 | 0.40 | 0 | – | 0.95 | 5.5 | last | 0.40 | 0.95 | 5.5 | 2.00 |
| 3 | Vise | 5 | 0.40 | 0 | – | 0.95 | 5.5 | last | 0.40 | 0.95 | 5.5 | 2.00 |
| 5 | Rah | 6 | 0.42 | 0 | – | 0.69 | 5.5 | last | 0.42 | 0.69 | 5.5 | 2.52 |
| 4 | Canine | 5 | 0.40 | 0 | – | 0.95 | 6.0 | basic | 0.38 | 0.95 | 5.75 | 1.98 |
| 13 | Dagger | 5 | 0.40 | 0 | – | 0.95 | 6.0 | basic | 0.38 | 0.95 | 5.75 | 1.98 |
| 11 | Rapier | 5 | 0.42 | 0.02 | – | 0.95 | 7.25 | basic | 0.38 | 1.14 | 5.75 | 2.12 |
| 19 | SumiyaNeedle | 5 | 0.42 | 0.02 | – | 0.95 | 7.25 | basic | 0.38 | 1.14 | 5.75 | 2.12 |
| 2 | Katana | 4 | 0.42 | 0 | – | 1 | 6.75 | last | 0.42 | 1 | 6.75 | 1.68 |
| 10 | Claymore | 4 | 0.46 | 0 | – | 0.96 | 6.75 | basic | 0.44 | 0.86 | 6.0 | 1.82 |
| 16 | Sword | 4 | 0.46 | 0 | – | 0.96 | 6.5 | basic | 0.44 | 0.86 | 6.0 | 1.82 |
| 18 | Scimitar | 4 | 0.48 | 0 | 0.02 | 0.96 | 6.0 | basic | 0.44 | 0.86 | 6.0 | 1.88 |
| 9 | Spear | 4 | 0.48 | 0 | 0.02 | 0.96 | 8.0 | basic | 0.44 | 0.86 | 7.25 | 1.88 |
| 6 | bostaff | 4 | 0.44 | 0 | – | 1.15 | 6.5 | custom | 0.57 | 1.4 | 7.0 | 1.89 (finisher 2.99) |
| 8 | Hammer | 3 | 0.54 | 0.1 | 0.08 | 0.9 | 8.0 | last | 0.54 | 0.9 | 8.0 | 1.82 |
| 7 | Mace | 4 | 0.54 | 0.1 | 0.08 | 1 | 6.75 | custom | 0.57 | 0.9 | 29.5 | 2.39 |
| 12 | Executer | 3 | 0.50 | 0.08 | 0.04 | 1.02 | 7.75 | basic | 0.46 | 1.1 | 5.75 | 1.54 |
| 15 | Slayer | 3 | 0.58 | 0 | 0.12 | 0.86 | 8.75 | last | 0.58 | 0.86 | 8.75 | 1.74 |
| 14 | Oblitar | 4 | 0.52 | 0.08 | 0.06 | 1 | 7.0 | basic | 0.42 | 1 | 6.75 | 2.14 |
| 17 | StarkAxe2 | 4 | 0.52 | 0.08 | 0.06 | 1 | 7.5 | basic | 0.42 | 1 | 6.75 | 2.14 |

## Arial + sprint
Both ignore `m1last`, so the 0.6 flourish lockout never gates them. CD 1s each (Slayer arial 2s). Endlag 0.3 whiff / 0.05 hit. `hit` = lunge + reach.

| weapon | arial windup | lunge | reach | hit | sprint windup | lunge | reach | hit |
|---|---|---|---|---|---|---|---|---|
| Fist/Vise/Rah (defaults) | 0.42 | 11.1 | 7.0 | 18.1 | 0.44 | 13.3 | 7.0 | 20.3 |
| Canine/Dagger/Rapier/SumiyaNeedle | 0.42 | 11.1 | 8.0 | 19.1 | 0.42 | 13.3 | 7.5 | 20.8 |
| Katana | 0.42 | 11.1 | 9.5 | 20.6 | 0.44 | 13.3 | 8.5 | 21.8 |
| Claymore | 0.46 | 11.1 | 9.5 | 20.6 | 0.46 | 13.3 | 8.5 | 21.8 |
| Sword | 0.46 | 11.1 | 8.5 | 19.6 | 0.46 | 13.3 | 8.0 | 21.3 |
| Scimitar | 0.48 | 11.1 | 8.5 | 19.6 | 0.48 | 13.3 | 8.0 | 21.3 |
| bostaff | 0.44 | 11.1 | 9.0 | 20.1 | 0.44 | 11.9 | 8.5 | 20.4 |
| Spear | 0.48 | 11.1 | 10.0 | 21.1 | 0.48 | 13.3 | 9.0 | 22.3 |
| Hammer | 0.54 | 12.5 | 10.0 | 22.5 | 0.54 | 13.9 | 9.5 | 23.4 |
| Mace | 0.54 | 12.5 | 9.0 | 21.5 | 0.54 | 13.9 | 8.0 | 21.9 |
| Executer | 0.50 | 12.5 | 10.5 | 23.0 | 0.50 | 13.9 | 9.5 | 23.4 |
| Slayer | 0.68 | 20.0 | 10.75 | 30.8 | 0.58 | 13.9 | 9.75 | 23.6 |
| Oblitar/StarkAxe2 | 0.52 | 11.1 | 9.5 | 20.6 | 0.52 | 13.3 | 8.5 | 21.8 |

## Uppercut
Shared by all 19: none maps its own, so all run `defaultAttacks/uppercut` on WepBase's `dmgConfig.uppercut` row.
Windup 0.42, CD 2s, reach 6.25, lunge 6.7 (11.1 within 0.4s of a dash), hit 12.9 (17.4).
Weight-blind on purpose: the fast fallback for slow-m1 weapons, so it is exempt from the never-faster-than-m1 rule.

## Off-trend
Baselines. Light: m1 0.40–0.42, reach 5.5–6. Medium: m1 0.42–0.48, reach 6.5–6.75. Heavy: m1 0.50–0.58, reach 7–8.75.
Arial/sprint: light + medium 0.42–0.48 on 10/0.4 and 12/0.4 lunges; heavy 0.50–0.58 on 9/0.5 and 10/0.5.
- Range vs dps, check in the dmg pass: Rapier/SumiyaNeedle 7.25 and Spear 8.0 out-reach their class, Mace 6.75 under-reaches it, Scimitar is shorter and slower than Sword (6.0/0.48 vs 6.5/0.46).
- Katana: light-speed m1 (0.42, with Rah/Rapier), only medium with a `last` flourish.
- bostaff: custom multi-hit flourish (2.99 to finisher), own sprint lunge (9/0.48).
- Great axes: light/medium lunges (arial 10/0.4, sprint 12/0.4); flourish 0.42 is faster than their m1.
- Mace: shortest heavy m1 reach (6.75), offset by the cannon flourish.
- Slayer: biggest box (8.75 reach, 8.5 wide vs ≤7) and the arial outlier: 0.68 windup, 20 lunge, 30.8 hit reach, 2s CD.

## Flourish → follow-up
`flourishKb` lands the target ≈21.5 + 0.1·d out (d = their distance when hit), so follow-up spacing is constant. A fixed kb lands them d + 1.12·kb, so it drifts with d.
Margin = arial/sprint reach to their centre minus the landing spot, across the flourish's d range. Negative = short.

| weapon | lands | arial | sprint |
|---|---|---|---|
| Fist/Vise/Rah | 21.5–22.3 | −1.4 to −2.2 | +0.8 to 0 |
| Canine/Dagger/Rapier/SumiyaNeedle | 21.5–22.3 | −0.4 to −1.2 | +1.3 to +0.5 |
| Sword/Scimitar | 21.5–22.4 | +0.1 to −0.8 | +1.8 to +0.9 |
| Katana/Claymore/GreatAxe | 21.5–22.4 | +1.1 to +0.2 | +2.3 to +1.4 |
| bostaff | 21.5–22.5 | +0.6 to −0.4 | +0.9 to −0.1 |
| Spear | 21.5–22.5 | +1.6 to +0.6 | +2.8 to +1.8 |
| Hammer | 21.5–22.6 | +3.0 to +1.9 | +3.9 to +2.8 |
| Executer | 21.5–22.3 | +3.5 to +2.7 | +3.9 to +3.1 |
| Slayer | 21.5–22.6 | +11.3 to +10.2 | +4.1 to +3.0 |

Mace skipped: the cannon ragdolls from up to 29.5 out, it is not a follow-up ender.
- Constant shortfalls (lights, Sword/Scimitar, bostaff arial) are small and identical every hit, so walking in covers them.
- 2026-11-16: GreatAxe (fixed kb 18) and bostaff (16) moved to `flourishKb`. Their fixed push drifted with d and left the follow-up short by up to 5–6.

## Findings
- The 0.6 flourish lockout is flat across all weight classes. The Mace cannon sets none on hit; on a whiff it holds the attack lock for 0.4 instead.
- Flourishes armour like any m1 swing, but no `basic` one exceeds 0.46 and `custom` ones never armour, so only Hammer and Slayer's `last` flourishes do.
- `basic`/`custom` flourishes skip the previous swing's endlag (Executer/great axes start theirs 0.08 sooner, Mace 0.1, Rapier/SumiyaNeedle 0.02). Kept through the cfg migration.
- Most `basic`/`custom` flourishes reach shorter than their own m1 (Executer −2, Rapier/SumiyaNeedle −1.5), so a string landed at max m1 range whiffs its flourish.
- 2026-11-16: arial/sprint windups raised to their m1 where faster (Claymore/Spear/Executer arial, Hammer/Mace both, Slayer sprint, GreatAxe both). Anim speed scaled on Slayer sprint and GreatAxe arial/sprint to keep the swing on the hit. Neither gets armour, so a heavy's arial is still unarmoured for longer than its m1.
- Raw timers (`endlag`, 0.6 lockout, Mace 0.4, bostaff 0.1/0.2, uppercut's 3×0.04 retry) ignore atkRate/timeScale, so a speed mod only shrinks windups.
- 2026-11-16: one string reset for every m1, idle > 2×(windup+0.08+endlag) scaled. A parried swing restarts it, so parry trading never resets the string (it did: 12 weapons had a pasted 1s line, and neither rule survived a light vs heavy trade).
- Great axe m1 rows are `weighEnum.Medium`, so being parried stuns them 0.4 like a medium, not the heavy 0.3: resolveParry reads the dmg row's weight, not the weapon class.
- Mace cannon roots you during windup (walkSpeed −100), its box spans 3.5 → 29.5 out (7 wide), then it recoils you 20 back over 0.5s.
- bostaff flourish: 10 ticks every 0.1 from 0.57, then the finisher (`flourishKb`) 0.1 raw later.
- Fists have no arial/sprint files, so they run `defaultAttacks` on WepBase's fallback dmg row.
- Every lunge ends at or before its hit except bostaff's sprint (T 0.48, hit 0.44), so the box mostly lands at rest.
- Lunges barely vary (arial 11.1–12.5, sprint 12–13.9), so reach differences come from the boxes, not the movement.
- 2026-11-17 m1 speed pass: every light + medium m1 +0.02, heavies kept. Override flourishes +0.02, arial/sprint raised only where under the new m1, anim speeds × old/new windup. Scimitar/Spear gain 0.02 armour, accepted.
- In an air combo (`floating > 0`), floatBonus adds 1.5 to the box and HitboxQuery's range re-derive adds 1.5 more range: front edge +2.25.
- 2026-11-17 TRIAL, owner keeps it for now: guard lead `GUARD_LEAD_K` ½ (WepBase, rule COMBAT §8; m1 off the faster of m1/flourish). Slayer m1 0.09, Hammer/Mace 0.07, arials up to 0.14. Above ⅓ an armoured heavy beats a light in a mutual tap (its armour is up when the light lands). 0 = off.

## Scorer
`BALANCING.md/scorer` (run it). v2: `power = dps × (0.85 + 0.15·1.6·(pps − 2)/80) / (windup − 0.25)^0.7 × reach^0.6`, roster mean = 1, base atkRate. Knobs top of file.
- dps/pps are per string, each hit landing with chance 0.5, so backloaded flourishes (Mace cannon) count less.
- Posture pays guard breaks (frequent in playtest): B = 0.15 of the fight blocked, a break = 1.6 true stun of free dps. The heavy block stun (0.1, `Weps/Heavy` onBlocked) isn't counted: a heavy's 0.5+ between swings is time to dash out.
- Speed is the reactable window (`windup − R`, R = reaction + ping), at ^0.7 because dps already counts windup. Armour not counted: playtest says nobody plays around it.
- Calibrated to playtest (2026-11-17, before the m1 speed pass): Katana, lights, Claymore top, Rah lowest of those, Mace under the lights but best heavy, Slayer near the bottom. Tightest spread keeping that order was 0.75–1.16, pinned by Mace.
- Recalibrated after the speed pass (playtested, feels normal): Mace tied Claymore at the top, owner wanted it lower. Counting the block stun as a never-cut string overcounted Mace's cannon, and B 0.25 → 0.15. Now 0.83–1.13: Mace level with Spear/Scimitar, under the 0.40 lights + Katana, best heavy. Mace's lead is posture (posMult 1.4 + kb 6 swings, the cannon).
- Executer/Oblitar/StarkAxe2/Slayer m1s score ~25% under the lights: their rows do ~half Mace/Hammer's posture per swing (posMult 1). Playtest: decent, their heavies help a bit.

## Not covered yet
Heavy attacks (special moves on real cooldowns), and arial/sprint/uppercut in the scorer.
