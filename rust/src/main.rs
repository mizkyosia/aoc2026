use dialoguer::{Select, theme::ColorfulTheme};
use std::{fs, time::Instant};

pub mod calendar;
pub mod util;

pub use util::*;

const BASE_PATH: &str = "../inputs/day";

fn main() {
    let items: Vec<String> = (1..=12).map(|x| format!("Day {:02}", x)).collect();

    let mut day: Option<usize> = None;
    let mut first = true;

    loop {
        // print!("\x1B[2J\x1B[1;1H");

        if let Some(day) = day {
            let day = day as u8 + 1;

            if let Some(func) = get_day(day) {
                let path = BASE_PATH.to_owned() + &day.to_string() + ".txt";

                let input = fs::read_to_string(path).unwrap();

                let start = Instant::now();
                let sol = func(input);
                let end = Instant::now();
                println!("\n=== Day {:02} ===", day);
                println!("  · Part 1: {}", sol.0);
                println!("  · Part 2: {}", sol.1);
                println!("  · Time : {:?}", end - start);
            }
        } else if !first {
            break;
        }

        first = false;

        day = Select::with_theme(&ColorfulTheme::default())
            .with_prompt("\n\nChoose a day (or q to exit) :")
            .items(&items)
            .interact_opt()
            .unwrap();
    }
    println!("Error :(");
}

fn get_day(day: u8) -> Option<AoCFunction> {
    match day {
        1 => Some(calendar::day1::solve),
        2 => Some(calendar::day2::solve),
        3 => Some(calendar::day3::solve),
        4 => Some(calendar::day4::solve),
        5 => Some(calendar::day5::solve),
        6 => Some(calendar::day6::solve),
        7 => Some(calendar::day7::solve),
        8 => Some(calendar::day8::solve),
        9 => Some(calendar::day9::solve),
        10 => Some(calendar::day10::solve),
        11 => Some(calendar::day11::solve),
        12 => Some(calendar::day12::solve),
        _ => None,
    }
}
