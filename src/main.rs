use serde::{Serialize};
use std::fs::File;
use std::io::Write;
use rand::distributions::Alphanumeric;
use rand::{thread_rng, Rng};

#[derive(Serialize)]
struct Пользователь {
    имя: String,
    возраст: u32,
}

fn main() {
    // Создаем экземпляр структуры Пользователь
    let пользователь = Пользователь {
        имя: String::from("Алексей"),
        возраст: 30,
    };

    // Генерируем случайное имя файла
    let rng = thread_rng();
    let случайное_имя_файла: String = rng
        .sample_iter(&Alphanumeric)
        .take(10)
        .map(char::from)
        .collect::<String>()
        + ".json";

    // Сериализуем структуру в JSON
    let json_данные = serde_json::to_string_pretty(&пользователь).expect("Не удалось сериализовать в JSON");

    // Сохраняем в файл
    let mut файл = File::create(&случайное_имя_файла).expect("Не удалось создать файл");
    файл.write_all(json_данные.as_bytes()).expect("Не удалось записать в файл");

    println!("Данные пользователя сохранены в файл: {}", случайное_имя_файла);
}