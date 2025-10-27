# colorr

A Flutter app that randomly generates colors on every tap of a user.

## How it works

The app starts with a random background. Every tap you make, adds a change of color in HSL format. It is done so with an animation of Hue value first, then Saturation value, and then Lightness. Overall animation by default is 3 seconds.

## Comments

The app is in some sense over-engineered. But I tried to keep it simple.
For example, if it was a real product(for whatever reason), no cubit would be needed, and everything could have been done in a state. But, I wanted to show the familiarity with architecture.

Best of Luck,
Fima