# The map structure

In order to create maps that fit the game logic that i built,
there are some rules when designing a map

0. **Basic requirement**: an object layer named *`solid`* to create level collision and an object layer named *`obj`* with only a point that has type `player` that indicates where the player should spawn when the level start
1. To add a flag, you should draw the flag tile manually,
then set up its hitbox by creating a rectangle in the *`obj`* layer, set its type to flag.   
The size of the hitbox should be width 18px and height 36px  
In tiled, choose the set `class` or `type` in the object properties panel
2. To add a trampoline, create a new rectangle in the *`obj`* layer, set its type to trampoline  
The size of it should be 18x18

[Return to readme.md]

[Return to readme.md]: ../README.md