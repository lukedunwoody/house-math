# Onboarding Flow

This document outlines the onboarding flow, which should take comfortably less than three minutes for the SSC.

> This represents text shown to users.

v0.2.1

Last change:
Add demo text

Notes:
Add the box text for each demo and fix formatting.

## Screen 1 - Hook

**On Screen:**

- $100 balance
- Large, minimal slot machine
- Large spin button for $5 spins

The user spins three times, with one win, one near miss, and one miss in random order.

**After Third Spin**

Change the spin button to Auto Spin. After the user selects it, run one slightly faster spin, then progressively increase the speed over three more full spins until the reels blur.

Then fade in a chart showing the user's bankroll on the y-axis ($0–$200) and the number of spins on the x-axis (0–50). Simulate repeated $5 bets with a 95% RTP, and show the bankroll dropping to zero.

**After bankruptcy, display:**

> You lost all your money in **XXX spins.**
>
> This random simulation used odds similar to real slot machines.
>
> The slot machine didn't take your money with luck alone, it had an edge: a mathematical advantage built into its payouts and probabilities.
>
> Over time, that edge works against you.

Button:
> See how the edge works ->

## Screen 2 - Expected Value

Idea: "I win most of the time, why do I still lose money?"

> Ever wondered why you can win most the time and still lose money?
>
> The house edge still exists no matter how often you win. Big, rare loses can outweigh small, frequent wins.
>
> Green dominates the orbs below. Merge them to reveal that the red orbs total more.

**On Screen:**

Start with a bunch of floating orbs. Many small green orbs roaming a few big red orbs. Click a button to merge them into two big orbs that show that the red totals more than the green, even though green dominated the screen at first.

## Screen 3 - The Edge Builds Up

Idea: "The house edge has a bigger impact the more you play."

> The house edge has a bigger impact the more you play.
>
> Test it with the scale: each press adds a $10 red ball and a $9 green ball.
>
> At first, the scale is nearly balanced. Add more balls, and it tilts further toward red.

**On Screen:**

Start with a scale with a $9 green ball and $10 red ball. The scale only tilts slightly towards red. Let the user add more balls equally to both sides. As more balls are added, the skew towards red gets bigger.

## Screen 4 - How Rare is Rare

Idea: Rare events are much rarer than we can perceive.

> Our brains struggle to understand extremely rare events.
>
> A one-in-a-million chance is hard to picture, even when the number sounds small.
>
> Use the slider to zoom out and see just how small that chance really is.

**On Screen:**

Start with a small square that represents a very low probability (ie. 1 in a million) and add a slider to let the user zoom out to show them just how rare it actually is.

## Screen 5 - Thank You

>### Thank you for trying House Math!
>
> You've now seen why the house has an edge over time.

> Choose what to explore next:

Button:
>#### Explore the simulations
> 
> Retry with different values and see how each simulation plays out.

Button:
>#### Test your intuition
>
> Play a quick game and see if you can tell which event is more likely.

> *You can revisit this introduction anytime in Settings.*
