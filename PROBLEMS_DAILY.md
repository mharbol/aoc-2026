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

## [Day 3](lua/solution/day03.lua) for [Problem 3](https://adventofcode.com/2026/day/3)
I waited until the following evening to finish today.
For part 1, I let the tree I was on be the upper left of any squares and expanded out at each tree to find squares.
Part 2 was surprising with how well it worked.
I let the current tree be the leftmost and uppermost if the square was upright and added a `k` (a "kicker") to rotate the square.
Since the adder went up to the length to the end of the column,
making the kicker less than row number ensured the current tree was always the leftmost and eliminated the possibility of duplicate squares.
I realize that part 1 is the same as part 2 when the kicker is always zero,
but I'll keep the two different implementations so part 1 does not create a bunch of needless loops.

## [Day 4](lua/solution/day04.lua) for [Problem 4](https://adventofcode.com/2026/day/4)
Today went very smoothly.
In part 1, I tested potential sequence sizes by testing all characters in the barcode at the corresponding positions in the sequence.
If they were all the same character (ignoring `?`s) then that position in a sequence of that size was valid.
From there, I increased the sequence size until one passed.
For part 2, I was worried that simply concatenating all the barcodes and calculating would be very slow, but it ran super quickly.
This one would be fun to do with iterators.

## [Day 8](lua/solution/day08.lua) for [Problem 8](https://adventofcode.com/2026/day/8)
I leaned into how math heavy today was.
Therefore my part 1 solution worked first try on my part 2 solution.
<details>
<summary>Math-heavy explanation follows:</summary>
    At every "step" in the solution, you add that step number of characters to the expanded sequence.
    If $k$ is
</details>

<!--
## [Day 5](lua/solution/day05.lua) for [Problem 5](https://adventofcode.com/2026/day/5)
## [Day 6](lua/solution/day06.lua) for [Problem 6](https://adventofcode.com/2026/day/6)
## [Day 7](lua/solution/day07.lua) for [Problem 7](https://adventofcode.com/2026/day/7)
## [Day 9](lua/solution/day09.lua) for [Problem 9](https://adventofcode.com/2026/day/9)
## [Day 10](lua/solution/day10.lua) for [Problem 10](https://adventofcode.com/2026/day/10)
## [Day 11](lua/solution/day11.lua) for [Problem 11](https://adventofcode.com/2026/day/11)
## [Day 12](lua/solution/day12.lua) for [Problem 12](https://adventofcode.com/2026/day/12)
-->
