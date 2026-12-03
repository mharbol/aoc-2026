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

<!--
## [Day 2](lua/solution/day02.lua) for [Problem 2](https://adventofcode.com/2026/day/2)
## [Day 4](lua/solution/day04.lua) for [Problem 4](https://adventofcode.com/2026/day/4)
## [Day 5](lua/solution/day05.lua) for [Problem 5](https://adventofcode.com/2026/day/5)
## [Day 6](lua/solution/day06.lua) for [Problem 6](https://adventofcode.com/2026/day/6)
## [Day 7](lua/solution/day07.lua) for [Problem 7](https://adventofcode.com/2026/day/7)
## [Day 8](lua/solution/day08.lua) for [Problem 8](https://adventofcode.com/2026/day/8)
## [Day 9](lua/solution/day09.lua) for [Problem 9](https://adventofcode.com/2026/day/9)
## [Day 10](lua/solution/day10.lua) for [Problem 10](https://adventofcode.com/2026/day/10)
## [Day 11](lua/solution/day11.lua) for [Problem 11](https://adventofcode.com/2026/day/11)
## [Day 12](lua/solution/day12.lua) for [Problem 12](https://adventofcode.com/2026/day/12)
-->
