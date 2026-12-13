# Onboarding Flow

This document outlines the onboarding flow, which should take comfortably less than three minutes for the SSC.

> This represents text shown to users.

v0.2.0

Last change:
Add new demos

Notes:
New demos that are now much shorter, clearer, and need less context.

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
> This was a random simulation with odds similar to real slot machines.
> 
> The slot machine didn't take your money with luck, it used math.

Button:
> See how the math works ->

## Screen 2 - Expected Value

Idea: "I win most of the time, why do I still lose money?"

> Expected value is the average amount you will win or lose per bet over time, calculated by multiplying each result by its probability and adding them together. This means a result with a low probability can outweigh a more likely one if the result is extreme enough.
>
> Picture this as two rectangles: the width (x-axis) represents probability, the height (y-axis) represents the money won or lost, and the area shows how much that outcome changes the average.

**On Screen:**

Start with a bunch of floating orbs. Many small green orbs roaming a few big red orbs. Click a button to merge them into two big orbs that show that the red totals more than the green, even though green dominated the screen at first.

## Screen 3 - The Edge Builds Up

Idea: "The house edge has a bigger impact the more you play."

**On Screen:**

Start with a scale with a $9 green ball and $10 red ball. The scale only tilts slightly towards red. Let the user add more balls equally to both sides. As more balls are added, the skew towards red gets bigger.

## Screen 4 - How Rare is Rare

Idea: Rare events are much rarer than we can percieve.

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
