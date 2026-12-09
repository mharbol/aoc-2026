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

At every "step" in the solution, we add that step's number of characters to the expanded sequence.
If $k$ is the number of characters in the seed,
then at step $1$ there are $k + 1$ elements in the expanded sequence.
At step $2$ there are $k + 1 + 2$ elements.
At step $n$ there are $k + 1 + 2 + ... + n$ elements in the expanded sequence.
If we let $I$ be the length of our final sequence (as well as the maximum index of a character expanded after $N$ steps) for $I \in \mathbb{Z^+}; N \in \mathbb{Z^+}$,
then with the <a href="https://en.wikipedia.org/wiki/Triangular_number">triangular number formula</a> we get:

$$I = k + \frac{N (N + 1)}{2}$$

where $N$ is the number of steps taken to complete that sequence.

If our current index is $i \in \mathbb{Z^+}; i \le I$, we can find the smallest value of $I$ by first solving for $N$.
Using the previous formula, we know:

$$N^2 + N + 2(k - i) \le 0$$.

So with the <a href="https://en.wikipedia.org/wiki/Quadratic_formula">quadratic formula</a> we get:

$$N = \left\lceil \frac{-1 + \sqrt{1 + 8 (i - k)}}{2} \right\rceil$$.

We then compute $I$ using the triangular number formula.
In Lua it looks like this:

```lua
local N <const> = math.ceil((math.sqrt(1 + 8 * (i - k)) - 1) / 2)
local I <const> = k + (N * (N + 1)) // 2
```

Since $i \le I$ and $I$ is the smallest possible length of the sequence,
then a corresponding index must be $I - i$ ahead of $N$ in the final sequence
(given that at each step, we append index $1$ through $N$ to the sequence in reverse order).
That mean that the character at $i$ is the same as the character at $N + I - i$.
If this value is in the span of the seed value, we know the index.
If it is greater, we can repeat the process on the new index until the result is in range.
In Lua:

```lua
local function getLowerIndex(i, k)
    if i <= k then
        return i
    else
        local N <const> = math.ceil((math.sqrt(1 + 8 * (i - k)) - 1) / 2)
        local I <const> = k + (N * (N + 1)) // 2
        -- This is a test to see if the `i` value is in bounds
        -- assert((k + (N * (N - 1)) // 2) <= i and i <= I,
        --     "Fail 'I' check: I: " .. I .. ' I_less: ' .. (k + (N * (N - 1)) // 2) .. ' i: ' .. i)
        return getLowerIndex(N + (I - i), k)
    end
end
```

Hopefully that is enough to solve it.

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
