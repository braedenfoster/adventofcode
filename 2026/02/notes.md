# Day 02 Notes

## Part 1

There is a repeating pattern of 6 colours (ROYGBV)

example: roygbvroygbvroygbvroygbvroygbv...

The input tells us which colour to go to next.
The colour in a given input is basically a jump instruction to the next occurrence in the pattern.

We need to return the total distance

### Solution

Fold over the input colours and store the state as `{pos: 0, total: 0}`. `pos` keeps track of where we are in each iteration over 'roygbv'. Then we calculate the distance from the last position by subtracting the target from the position, unless our position is less than the target, in that case we just `pattern.len() - pos + target`. In the fold we just accumulate the total by the distance we just calculated.

## Part 2

We need to rearrange our letters so that the total distance is as large as possible.

We can solve by starting at 'r' and then traversing in reverse pattern order. As we traverse we need to make sure to add the colour as many times it occurs in the input. Putting repeated items next to each other gives us a greater distance of 6 between each item.
