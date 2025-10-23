use std::fs::File;
use std::io::Write;
use serde::{Serialize, Deserialize};
use serde_json;
use rand;

#[derive(Serialize, Deserialize, Debug)]
struct User {
    name: String,
    age: u32,
}

fn main() {
    let user = User {
        name: String::from("John Doe"),
        age: 30,
    };

    // Генерируем случайное имя файла
    let random_filename = format!("user_data_{}.json", rand::random::<u32>());
    
    // Сериализуем структуру в JSON
    let json_data = serde_json::to_string(&user).expect("Ошибка сериализации");
    
    // Сохраняем в файл
    let mut file = File::create(&random_filename).expect("Ошибка создания файла");
    file.write_all(json_data.as_bytes()).expect("Ошибка записи в файл");
    
    println!("Данные пользователя сохранены в файл: {}", random_filename);
}