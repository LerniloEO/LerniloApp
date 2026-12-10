use disvortilo::{ESPERANTO_SPLIT_WORDS, Word, WordPartFlags, parse_detailed, rank};
use flutter_rust_bridge::frb;
use regex::Regex;

#[frb(sync)]
pub fn get_possible_dictionary_entries(word: &str) -> Vec<String> {
    let words = Regex::new(ESPERANTO_SPLIT_WORDS)
        .unwrap()
        .find_iter(word)
        .map(|mat| mat.as_str())
        .collect::<Vec<&str>>();
    if words.len() != 1 {
        return vec![];
    }
    let word = words[0];

    let mut options = vec![];

    // 1. check if the word has a direct translation

    options.push(word.to_string());

    let parsed_raw = parse_detailed(word);

    if let Ok(parsed) = parsed_raw {
        if let Some(parsed) = rank(parsed, Some(1)).into_iter().next() {
            // let roots = get_roots(&parsed);

            if parsed
                .parts
                .last()
                .unwrap()
                .flags
                .contains(WordPartFlags::POS)
            {
                let _last_pos = parsed.parts.last().unwrap();
                let last_end: String = parsed
                    .original
                    .chars()
                    .skip(_last_pos.start)
                    .take(_last_pos.end - _last_pos.start + 1)
                    .collect();

                // 2. check if the main part of the word (except the pas POS) has a translation
                // For this, we try all different word endings (POSs)

                let main_part: String = parsed.original.chars().take(_last_pos.start).collect();
                let candidate_words = get_matching_end_order(&last_end)
                    .into_iter()
                    .map(|&ending| main_part.clone() + ending)
                    .collect::<Vec<String>>();
                options.extend(candidate_words);
            }
        }
    }

    if word.chars().next().unwrap().is_uppercase() {
        options.extend(get_possible_dictionary_entries(
            word.to_lowercase().as_str(),
        ));
    }

    options
}

fn get_roots(word: &Word) -> Vec<String> {
    let mut options: Vec<String> = Vec::new();

    for (i, word_part) in word.parts.iter().enumerate() {
        if word_part
            .flags
            .intersects(WordPartFlags::ROOT | WordPartFlags::FULL_WORD | WordPartFlags::NAME)
        {
            options.push(
                word.original
                    .chars()
                    .skip(word_part.start)
                    .take(word_part.end - word_part.start + 1)
                    .collect(),
            );
        }
        if word_part.flags.intersects(WordPartFlags::CORRELATIVE_START) && word.parts.len() > i {
            let next_word_part = &word.parts[i + 1];
            if next_word_part
                .flags
                .contains(WordPartFlags::CORRELATIVE_END)
            {
                options.push(
                    word.original
                        .chars()
                        .skip(word_part.start)
                        .take(next_word_part.end - word_part.start + 1)
                        .collect(),
                );
            }
        }
    }

    options
}

fn get_matching_end_order(end: &str) -> &'static [&'static str] {
    // Try words without an end first (e.g. min -> mi)
    // We ignore ojn, an, ajn, as, os, is, us, and u since they all do not have a translation

    static ORDER_O: [&str; 9] = ["", "o", "on", "oj", "i", "a", "aj", "e", "en"];
    static ORDER_A: [&str; 9] = ["", "a", "aj", "e", "en", "o", "on", "oj", "i"];
    static ORDER_E: [&str; 9] = ["", "e", "en", "a", "aj", "i", "o", "on", "oj"];
    static ORDER_I: [&str; 9] = ["", "i", "o", "on", "oj", "a", "aj", "e", "en"];

    match end {
        "o" | "on" | "oj" | "ojn" => &ORDER_O,
        "a" | "an" | "aj" | "ajn" => &ORDER_A,
        "e" | "en" => &ORDER_E,
        "i" | "as" | "os" | "is" | "us" | "u" => &ORDER_I,
        _ => &ORDER_O,
    }
}

#[cfg(test)]
mod tests {
    use super::*;
    use disvortilo::{Word, WordPart, WordPartFlags};

    #[test]
    fn test_get_roots() {
        let word = Word {
            original: "malgranda".to_string(),
            parts: vec![
                WordPart {
                    flags: WordPartFlags::PREFIX,
                    start: 0,
                    end: 2,
                },
                WordPart {
                    flags: WordPartFlags::ROOT,
                    start: 3,
                    end: 8,
                },
            ],
        };

        let roots = get_roots(&word);
        assert_eq!(roots, vec!["granda"]);
    }

    // #[test]
    // fn test_test() {
    //     let parsed = parse_detailed("malgrandiga").unwrap();
    //     println!("{:?}", parsed);
    //     let ranked = rank(parsed, Some(1));
    //     println!("{:?}", ranked);
    //     let roots = get_roots(&ranked[0]);
    //     println!("{:?}", roots);
    // }
    //
    // #[test]
    // fn test_get_possible_dictionary_entries() {
    //     let entries = get_possible_dictionary_entries("malgrandiga");
    //     println!("{:?}", entries);
    //     // assert!(entries.contains(&"malgranda".to_string()));
    // }

    #[test]
    fn test_lowercase() {
        let entries = get_possible_dictionary_entries("Dankon");
        assert!(entries.contains(&"danko".to_string()));
    }
}
