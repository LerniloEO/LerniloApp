pub use disvortilo::Word;
use disvortilo::{get_tags_from_words, parse_detailed};

#[flutter_rust_bridge::frb(sync)]
pub fn parse(word: &str) -> Option<Vec<Word>> {
    parse_detailed(word).ok()
}

pub fn get_tags(word: Vec<String>) -> Option<Vec<String>> {
    match get_tags_from_words(word.iter().map(|string| string.as_str()).collect()) {
        Ok(value) => Some(Vec::from_iter(value)),
        Err(_) => None,
    }
}

#[flutter_rust_bridge::frb(init)]
pub fn init_app() {
    flutter_rust_bridge::setup_default_user_utils();
}
