use crate::Solution;

fn solve_line(line: &Vec<char>) -> usize {
    let mut len = 1;
    let mut i = 0;
    // Foreach char
    'outer: while i < line.len() {
        let mut j = i + len;
        // For checking that '?' cannot be 2 letters at the same time
        let mut c = if line[i] == '?' { None } else { Some(line[i]) };
        // Check possible repetitions of said char
        while j < line.len() {
            if let Some(ref col) = c {
                if *col != line[j] && line[j] != '?' {
                    len += 1;
                    i = 0;
                    // Ugly ass loop restart
                    continue 'outer;
                }
            } else if line[j] != '?' {
                c = Some(line[j]);
            }
            j += len;
        }
        i += 1;
    }
    len
}

pub fn solve(input: String) -> Solution {
    let mut part1 = 0;
    let mut line = Vec::new();
    let split = input.split_terminator("\n");

    for l in split {
        line.extend(l.chars());
        part1 += solve_line(&line);
        line.clear();
    }

    let part2 = solve_line(&input.replace("\n", "").chars().collect());

    Solution(part1.to_string(), part2.to_string())
}
