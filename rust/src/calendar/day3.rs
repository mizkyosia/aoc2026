use crate::Solution;

pub fn solve(input: String) -> Solution {
    let map: Vec<Vec<bool>> = input
        .split_terminator("\n")
        .map(|l| {
            l.chars()
                .map(|c| match c {
                    '.' => false,
                    '#' => true,
                    _ => unreachable!(),
                })
                .collect()
        })
        .collect();

    let mut part1 = 0;
    let mut part2 = 0;

    for y1 in 0..map.len() {
        for x1 in 0..map[0].len() {
            if !map[y1][x1] {
                continue;
            }

            for (x2, y2) in (x1 + 1..map[0].len()).zip(y1 + 1..map.len()) {
                if map[y2][x2] && map[y2][x1] && map[y1][x2] {
                    part1 += 1;
                }
            }
            for y2 in y1 + 1..map.len() {
                for x2 in x1 + 1..map[0].len() {
                    let dx = x2 - x1;
                    let dy = y2 - y1;

                    if x1 >= dy
                        && y1 + dx < map.len()
                        && y2 + dx < map.len()
                        && map[y2][x2]
                        && map[y1 + dx][x1 - dy]
                        && map[y2 + dx][x2 - dy]
                    {
                        part2 += 1;
                    }
                }
            }
        }
    }

    Solution(part1.to_string(), (part1 + part2).to_string())
}
