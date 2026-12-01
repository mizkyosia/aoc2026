use std::collections::HashMap;

use crate::Solution;
use crate::transform::Transform;

pub fn solve(input: String) -> Solution {
    let mut occurences = HashMap::<u64, u32>::new();

    input.split_terminator("\n").for_each(|i| {
        occurences
            .entry(i.parse().unwrap())
            .and_modify(|id| {
                *id += 1;
            })
            .or_insert(1);
    });

    let mut w: Vec<_> = occurences.iter().collect();

    w.sort_by(|a, b| b.1.cmp(a.1));

    Solution(
        format!("{}", w[0..=2].iter().map(|i| i.0).product::<u64>()),
        format!(
            "{}",
            w[(w.len() - 3)..=(w.len() - 1)]
                .iter()
                .map(|i| i.0)
                .product::<u64>()
        ),
    )
}
