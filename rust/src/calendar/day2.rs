use crate::Solution;

pub fn solve(input: String) -> Solution {
    let mut dist: u32 = 0;
    let mut prev: u32 = 0;

    let mut dist_arr: [u32; 6] = [0, 0, 0, 0, 0, 0];

    for c in input.chars() {
        let c: u32 = match c {
            'r' => 0,
            'o' => 1,
            'y' => 2,
            'g' => 3,
            'b' => 4,
            'v' => 5,
            _ => continue,
        };

        dist += c;
        dist -= prev;
        if prev >= c {
            dist += 6;
        }
        prev = c;
        dist_arr[c as usize] += 1;
    }

    let mut acc = 0;
    let mut prev = 0;
    for (i, d) in dist_arr.iter().enumerate() {
        if *d == 0 {
            continue;
        }
        acc += d * 6;
        acc -= (i - prev) as u32;
        prev = i;
    }

    Solution(dist.to_string(), acc.to_string())
}
