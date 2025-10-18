// Определение структуры User с полями имя и возраст
use serde::{Serialize, Deserialize};
use rand::distributions::Alphanumeric;
use rand::{thread_rng, Rng};
use std::fs::File;
use std::io::Write;

#[derive(Serialize, Deserialize)]
struct User {
    name: String,
    age: u32,
}

fn main() {
    // Создание экземпляра структуры User
    let user = User {
        name: String::from("John Doe"),
        age: 30,
    };

    // Генерация случайного имени файла
    let random_string: String = thread_rng()
        .sample_iter(&Alphanumeric)
        .take(10)
        .map(char::from)
        .collect();
    let filename = format!("user_{}.json", random_string);

    // Сериализация и сохранение в файл
    let serialized_user = serde_json::to_string(&user).unwrap();
    let mut file = File::create(&filename).unwrap();
    file.write_all(serialized_user.as_bytes()).unwrap();

    println!("User data saved to file: {}", filename);
}