# [Advent of Code - 2026](https://adventofcode.com/2026/) Marcus' Version

Here are my notes for every day of 2026's Advent of Code solutions as I did them.

## [Day 1](lua/solution/day01.lua) for [Problem 1](https://adventofcode.com/2026/day/1)
Today was a pretty simple day for both parts.
In part 1, I counted the frequencies, sorted to get the highest first, and computed the product of the top three.
For part 2, I just had to update the sorting criteria to get the bottom three.

## [Day 2](lua/solution/day02.lua) for [Problem 2](https://adventofcode.com/2026/day/2)
This was a fun day.
In part 1 I struggled with Lua's 1-indexing and eventually made a good ROYGBV distance calculator.
I solved part 2 on paper first.
The best next instruction is the one you are currently on, the best after that is the one the farthest RGB distance away.
It was actually easier in Lua to find the next best ROYGBV than it was to sort the characters by that metric.
