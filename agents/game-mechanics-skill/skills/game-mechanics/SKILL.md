---
name: game-mechanics
description: Catalogue of 20 game design mechanics that make games fun (risk and reward, press your luck, synergy, so close, instant retry, tension and release...), each with how to build it, a prompt, an example and its common mistake. Use when the user asks for ideas to make a game more fun or engaging, or when designing or reviewing a mechanic, reward, level, shop or defeat screen.
---

# Game Mechanics That Make Games Fun

Transcription of the 20 images in a post by Gogna (@gognaa) on X, published on 2026-12-29:
<https://x.com/gognaa/status/2137959034422776174>

> Use these 20 game design tricks to make your game dangerously ADDICTIVE:
>
> (pro tip: give your AI the link to this post for faster implementation)
>
> #gamedesign #gamedev #indiedev

The text is the author's, word for word. Only two things are ours: the section "How to use it" and the lines marked *Drawing*, which describe what each figure shows.

## How to use it

1. Look at the game first: its design document if there is one, or its code. Say which of these mechanics it already has.
2. Pick the one to three that fit the question. Do not go through all twenty.
3. Check each proposal against the "Common mistake" of its mechanic, and against what the user has already decided.
4. Propose them with a recommendation, and say if they change the difficulty. Build only what the user accepts.
5. The listings are generic prompts. Adapt them to the game before using one.

## Contents

1. [Risk and Reward](#1-risk-and-reward)
2. [Press Your Luck](#2-press-your-luck)
3. [The Combo Meter](#3-the-combo-meter)
4. [Perfect Timing](#4-perfect-timing)
5. [Pick One of Three](#5-pick-one-of-three)
6. [Synergy](#6-synergy)
7. [Hard Counters](#7-hard-counters)
8. [One Resource, Two Uses](#8-one-resource-two-uses)
9. [Telegraphed Danger](#9-telegraphed-danger)
10. [The Power Spike](#10-the-power-spike)
11. [The Comeback](#11-the-comeback)
12. [The Closing Space](#12-the-closing-space)
13. [So Close](#13-so-close)
14. [Instant Retry](#14-instant-retry)
15. [The Surprise Reward](#15-the-surprise-reward)
16. [Race Your Ghost](#16-race-your-ghost)
17. [The Hidden Shortcut](#17-the-hidden-shortcut)
18. [Tension and Release](#18-tension-and-release)
19. [Tools That Open the World](#19-tools-that-open-the-world)
20. [Systems That Collide](#20-systems-that-collide)

## 1. Risk and Reward

**Abstract.** Make the dangerous choice pay more than the safe one. Players scare themselves, and they enjoy it.

**Figure 1.** Two ways to the same goal. Nobody is forced to be brave.

*Drawing: a player and a goal flag. A dashed arc over the top reads "Safe: slow, 1 coin". A straight red line past three groups of spikes reads "Risky: fast, 3 coins".*

**How to build it**

- a) **Give a safe option.** Anyone should be able to finish the slow way.
- b) **Put the prize next to the danger.** The reward and the risk belong in the same place.
- c) **Show both before the choice.** A risk only counts if the player saw it coming.

**Listing 1.** Paste this into your AI

```text
Add a risky route beside every safe one. It should be faster and hold about three times the reward. Make the danger visible before the player commits.
```

**Seen in.** *Burnout.* Driving into oncoming traffic fills your boost.

**Common mistake.** Paying so much for the risk that the safe route is never worth taking.

## 2. Press Your Luck

**Abstract.** Let players keep what they have, or bet all of it on one more step.

**Figure 2.** The pot keeps growing, and so does the pain of losing it.

*Drawing: rising bars of 10, 20, 40, 80 and 160, the last one in red. An arrow falls from it: "Slip: lose it all". Below: "Bank now, or risk one more?"*

**How to build it**

- a) **Grow the pot.** Each step should be worth more than the last.
- b) **Let them bank any time.** One button, always available.
- c) **Take everything on a slip.** The loss has to sting, or there is no bet.

**Listing 2.** Paste this into your AI

```text
Add an unbanked score that grows faster with every success. Let the player bank it at any moment. If they get hit first, they lose all of it.
```

**Seen in.** *Tony Hawk's Pro Skater.* Land the combo and it counts. Bail and it is gone.

**Common mistake.** Banking automatically. You just removed the decision.

## 3. The Combo Meter

**Abstract.** Reward players for not stopping. A timer runs down, and every hit fills it back up.

**Figure 3.** The meter turns single hits into one long streak.

*Drawing: a sawtooth line over time, with peaks at ×1, ×2, ×3 and ×4. "Every hit refills the timer". After the last peak it falls to zero: "No hit: the combo dies".*

**How to build it**

- a) **Start a short timer.** Begin with 2 seconds and tune from there.
- b) **Refill it on every hit.** Raise the multiplier at the same time.
- c) **Make the streak loud.** Bigger numbers, brighter colours, higher notes.

**Listing 3.** Paste this into your AI

```text
Add a combo meter. Each hit raises the multiplier and refills a 2 second timer. When it runs out, the combo ends. Raise the pitch of the hit sound with each step.
```

**Seen in.** *Devil May Cry.* Your style rank climbs with variety and falls when you get hit.

**Common mistake.** Letting one repeated move keep the combo alive forever.

## 4. Perfect Timing

**Abstract.** Give a much bigger reward for pressing at exactly the right moment.

**Figure 4.** The same button, worth three times more inside a small window.

*Drawing: a strip of time with an arrow, "Press", on its centre.*

| Early | Good | Perfect | Good | Late |
| --- | --- | --- | --- | --- |
| Nothing | 1× damage | **3× damage** | 1× damage | Nothing |

**How to build it**

- a) **Make normal timing work.** Beginners still need a good result.
- b) **Add a small perfect window.** Try 80 to 120 ms, then playtest.
- c) **Celebrate it.** A flash, a sound and a clear bonus.

**Listing 4.** Paste this into your AI

```text
Add a perfect window of 100 ms to the main action. Hitting it gives triple the effect, a flash and its own sound. Normal timing should still work.
```

**Seen in.** *Sekiro.* Deflect just as the blade lands and the enemy loses balance.

**Common mistake.** Hiding the cue. Players can't time what they can't see or hear.

## 5. Pick One of Three

**Abstract.** Offer three good upgrades and let players take one. Every run becomes their own.

**Figure 5.** Three upgrades, one choice, no going back.

*Drawing: three cards, "Faster: +20% speed", "Stronger: +1 damage" (chosen, in red) and "Luckier: +1 coin per kill". Beside the player: "Pick one. The others are gone."*

**How to build it**

- a) **Offer three, keep one.** More than three slows the game down.
- b) **Make them change the play.** Prefer new behaviour over small number bumps.
- c) **Pause the action.** Give them a moment to think.

**Listing 5.** Paste this into your AI

```text
After each level, pause and show three random upgrades. The player keeps one. Each should change how they play. Never show three of the same type.
```

**Seen in.** *Slay the Spire.* Most fights end with a choice of three cards.

**Common mistake.** One option that is always the best. Then it isn't a choice.

## 6. Synergy

**Abstract.** Let two weak things become something ridiculous together. Players feel like they broke the game.

**Figure 6.** Together they do far more than the sum of the parts.

*Drawing: bars of damage. "Oil only" 10, "Fire only" 15 and "Oil + fire" 80, with a dashed line in the last one at "10 + 15".*

**How to build it**

- a) **Give every item a tag.** Fire, oil, coins, speed.
- b) **Make items react to tags.** "Fire does more to anything oily."
- c) **Let a few combos go wild.** The best stories come from these.

**Listing 6.** Paste this into your AI

```text
Give every upgrade one or two tags. Make at least a third of the upgrades react to other tags. Multiply some effects instead of only adding them.
```

**Seen in.** *Balatro.* Some jokers add to your score. Others multiply it.

**Common mistake.** Balancing until nothing is ever overpowered.

## 7. Hard Counters

**Abstract.** Make every strong thing weak to something else, so players keep adapting.

**Figure 7.** No unit wins everywhere. That keeps all three useful.

*Drawing: a triangle of arrows. Fast "gets close to" Ranged, Ranged "outranges" Heavy, and Heavy "survives" Fast.*

**How to build it**

- a) **Start with three types.** Each beats one and loses to one.
- b) **Make the counter obvious.** Shape and colour should say it instantly.
- c) **Mix them together.** One type alone is solved. Two is a puzzle.

**Listing 7.** Paste this into your AI

```text
Create three enemy types that counter each other in a loop. Give each a clear shape. Then spawn mixed groups, so no single weapon solves every fight.
```

**Seen in.** *Pokémon.* Water beats Fire, Fire beats Grass, Grass beats Water.

**Common mistake.** Counters so strong that the fight is decided before it starts.

## 8. One Resource, Two Uses

**Abstract.** Make players spend the same resource on two things they badly need.

**Figure 8.** One tank feeds both survival and damage.

*Drawing: a half-full tank, "Energy", with an arrow to each side: "Heal: Stay alive" and "Attack: End it sooner". Above: "There is never enough for both".*

**How to build it**

- a) **Merge two resources.** Healing and special attacks work well.
- b) **Keep it scarce.** They should rarely afford both.
- c) **Earn it by playing well.** Hitting enemies is better than waiting.

**Listing 8.** Paste this into your AI

```text
Use one energy bar for both healing and special attacks. Hitting enemies refills it. Tune it so the player can usually afford only one of the two.
```

**Seen in.** *Hollow Knight.* Soul heals you or casts spells. You earn it by attacking.

**Common mistake.** Refilling it for free over time. Players will just hide and wait.

## 9. Telegraphed Danger

**Abstract.** Warn players before every attack. When they get hit, they blame themselves and try again.

**Figure 9.** Wind up, strike, recover. Each part tells the player what to do.

*Drawing: three frames of a figure with a stick. "Wind up, 0.6 s" (with an exclamation mark), "Strike, 0.1 s" (in red) and "Recover, 0.8 s".*

**How to build it**

- a) **Wind up.** Show a clear pose for about half a second.
- b) **Strike fast.** The attack itself can be quick.
- c) **Leave an opening.** The recovery is the player's turn.

**Listing 9.** Paste this into your AI

```text
Give every enemy attack three parts: a wind-up of about 0.6 s with its own pose and sound, a fast strike, then a recovery where the enemy is open to attack.
```

**Seen in.** *Punch-Out!!.* Every opponent gives away the punch before throwing it.

**Common mistake.** Using the same wind-up for two different attacks too early.

## 10. The Power Spike

**Abstract.** Make players feel weak, then let them be unstoppable for a few seconds.

**Figure 10.** The spike feels huge because the rest of the line is low.

*Drawing: power over time. A low line, "Hunted", jumps to a high block with a star, "Hunter: 10 seconds of glory", and drops back to "Hunted again".*

**How to build it**

- a) **Build pressure first.** Let enemies chase the player.
- b) **Flip the roles.** What hunted them should now run away.
- c) **End it on a countdown.** Warn them before it runs out.

**Listing 10.** Paste this into your AI

```text
Add a rare power-up that makes the player unstoppable for 10 seconds. Enemies turn and run. Change the music, and flash a warning in the last 3 seconds.
```

**Seen in.** *Pac-Man.* One pellet, and the ghosts start running from you.

**Common mistake.** Handing it out so often that strong becomes normal.

## 11. The Comeback

**Abstract.** Help whoever is losing, so everyone believes they can still win.

**Figure 11.** The further behind you are, the better your luck gets.

*Drawing: four runners in a line. An arrow from the last one reads "Further behind, better item".*

| Last | 3rd | 2nd | 1st |
| --- | --- | --- | --- |
| **Rocket** | Boost | Shield | Banana |

**How to build it**

- a) **Measure the gap.** Use distance, score or lives.
- b) **Hand out a chance, not a win.** The player still has to use it well.
- c) **Fade it as they catch up.** No help once the race is close.

**Listing 11.** Paste this into your AI

```text
Give better items to players who are further behind, based on distance to the leader. Reduce the help as they catch up. Never let it guarantee a win.
```

**Seen in.** *Mario Kart.* Last place gets the best items. First place gets a banana.

**Common mistake.** Slowing the leader for no visible reason. It feels like cheating.

## 12. The Closing Space

**Abstract.** Shrink the safe area over time. Players are pushed together, and every match builds to a finish.

**Figure 12.** The map does the work. Nobody can hide until the end.

*Drawing: three circles, one inside another, with dots for the players. From the outside in: "Minute 1: explore", "Minute 5: bump into people" and "Minute 10: no place to hide".*

**How to build it**

- a) **Start wide.** Give players time to explore.
- b) **Shrink in steps.** Announce each one before it moves.
- c) **End in a tiny space.** The last minute should be chaos.

**Listing 12.** Paste this into your AI

```text
Add a safe zone that shrinks in five steps. Show the next zone on the map 30 seconds early. Damage anyone outside, and increase it with each step.
```

**Seen in.** *Fortnite.* The storm turns a huge island into one small fight.

**Common mistake.** Closing so fast that players die to the zone and not to each other.

## 13. So Close

**Abstract.** Show players how near they were when they lost. "Almost" is why they press retry.

**Figure 13.** A loss at 94% feels like a promise.

*Drawing: a progress bar filled to 94%, marked "You died here", with its end marked "Boss defeated". Below: "I nearly had it. One more go."*

**How to build it**

- a) **Track the progress.** Distance, boss health or time.
- b) **Show it when they lose.** One bar, one marker, no clutter.
- c) **Mark their best.** Give them a line to beat.

**Listing 13.** Paste this into your AI

```text
On the lose screen, show one progress bar with where the player died, their best attempt and the goal. Put the retry button directly under it.
```

**Seen in.** *Cuphead.* When a boss beats you, you see how far you got.

**Common mistake.** Faking the near miss. Players notice, and they stop trusting you.

## 14. Instant Retry

**Abstract.** Put players back in the game in under a second. Hard games stay fun when failing is quick.

**Figure 14.** The shorter the loop, the more often they go around it.

*Drawing: a loop between two circles. From "Play" to "Fail": "Learn something". From "Fail" to "Play": "Back in under 1 second". In the middle: "No menus".*

**How to build it**

- a) **Cut every screen.** No menu, no loading, no confirm.
- b) **Restart close by.** Don't make them replay the easy part.
- c) **Reset everything cleanly.** Same level, same start, every time.

**Listing 14.** Paste this into your AI

```text
When the player dies, restart the attempt in under one second with a single button. Don't reload the scene. Reset positions and state in memory.
```

**Seen in.** *Super Meat Boy.* You are running again before you can get annoyed.

**Common mistake.** A slow death animation that nobody can skip.

## 15. The Surprise Reward

**Abstract.** Keep most rewards small and make a few of them huge. Not knowing is the fun part.

**Figure 15.** Most chests are fine. One of them makes the whole session.

*Drawing: five chests, "Small", "Small", "Small", "Jackpot" (in red, with a star) and "Small". Below: "You never know which chest it is".*

**How to build it**

- a) **Always give something.** An empty chest just feels bad.
- b) **Make the big one rare.** Start around 1 in 20.
- c) **Build up the reveal.** Two seconds of suspense before the prize.

**Listing 15.** Paste this into your AI

```text
Make chests drop a small reward most of the time and a huge one about 5% of the time. Guarantee a huge one after 30 chests. Add a short reveal.
```

**Seen in.** *Vampire Survivors.* A chest can hold one, three or five upgrades.

**Common mistake.** Selling the surprise for real money. That is gambling, not fun.

## 16. Race Your Ghost

**Abstract.** Let players compete with their own best run. The opponent is always exactly good enough.

**Figure 16.** You are racing somebody who plays just like you.

*Drawing: a track with a grey figure, "Your best run", and a red one further along, "You, now". Below: "0.4 seconds ahead of yourself".*

**How to build it**

- a) **Record the best run.** Save position and rotation over time.
- b) **Play it back see-through.** It must never block or distract.
- c) **Show the gap live.** "0.4 s ahead" is all they need.

**Listing 16.** Paste this into your AI

```text
Record the player's best run as position and rotation 20 times per second. Replay it as a see-through ghost with no collision. Show the time gap live.
```

**Seen in.** *Trackmania.* You restart again and again to beat a ghost by a hair.

**Common mistake.** Only offering the world record. Most players will never get near it.

## 17. The Hidden Shortcut

**Abstract.** Hide a faster way. Finding it makes players feel smarter than the game.

**Figure 17.** The same start and finish, with one path only for the curious.

*Drawing: a winding road from "Start" to "Finish", "The road everyone sees". A dashed red line cuts across it: "The gap one player spots".*

**How to build it**

- a) **Leave a small clue.** A gap, a coin, a crack in the wall.
- b) **Make it take skill.** Finding it is step one. Using it is step two.
- c) **Let it save real time.** It has to be worth telling a friend.

**Listing 17.** Paste this into your AI

```text
Add one hidden shortcut to each level. Hint at it with a small visual clue. It should take skill to use, and save 10 to 15% of the level time.
```

**Seen in.** *Super Mario Bros.* Run along the ceiling and you find the warp zone.

**Common mistake.** Hiding it so well that nobody ever finds it.

## 18. Tension and Release

**Abstract.** Follow every intense moment with a quiet one. Without rest, nothing feels intense.

**Figure 18.** Each peak is higher than the last, with room to breathe between.

*Drawing: tension over time, a wave that rises through "Fight", "Breathe", "Bigger fight", "Breathe" and "Boss".*

**How to build it**

- a) **Plan the peaks.** Draw the curve before you build the level.
- b) **Give real rest.** No enemies, softer music, a nice view.
- c) **Save the highest for last.** Each peak should beat the one before.

**Listing 18.** Paste this into your AI

```text
Pace each level as peaks and rests. After a big fight, give 20 to 30 seconds with no enemies and calmer music. Make every new peak harder than the last.
```

**Seen in.** *Left 4 Dead.* A hidden director builds the pressure, then lets you breathe.

**Common mistake.** Constant action. After five minutes it is only noise.

## 19. Tools That Open the World

**Abstract.** Show players a place they can't reach yet. Later, give them the tool that gets them there.

**Figure 19.** The world didn't change. The player did.

*Drawing: a tall block with a question mark on top. At its left, a player: "Hour 1: too high to reach". At its right, the player in red with a dashed arrow to the top: "Hour 3: you found a grappling hook".*

**How to build it**

- a) **Show the locked place early.** They need to remember it.
- b) **Give a tool, not a key.** It should also be fun everywhere else.
- c) **Lead them back.** Pass the old spot soon after they get it.

**Listing 19.** Paste this into your AI

```text
Place three areas the player can see but not reach. Later, give them a movement tool that opens all three. The tool must also be useful in normal play.
```

**Seen in.** *Metroid.* The Morph Ball turns tiny gaps into new paths.

**Common mistake.** A tool that works on one door and is never used again.

## 20. Systems That Collide

**Abstract.** Make simple rules that affect each other. Players will invent things you never planned.

**Figure 20.** Four simple parts, and a dozen things that can happen.

*Drawing: four circles joined by arrows. Fire "burns" Grass, Grass "hides" You, "you glide on" Wind, and Wind "spreads" Fire.*

**How to build it**

- a) **Write rules, not scripts.** "Fire burns grass", everywhere, always.
- b) **Connect every new thing.** Each should touch at least two others.
- c) **Leave the exploits in.** If it's fun and fair, it's a feature.

**Listing 20.** Paste this into your AI

```text
Define global rules between elements: fire burns grass, wind spreads fire, water puts it out. Apply them to every object, the player and enemies too.
```

**Seen in.** *Breath of the Wild.* Burn the grass, and the rising air lifts your glider.

**Common mistake.** Blocking every clever solution so only yours works.
