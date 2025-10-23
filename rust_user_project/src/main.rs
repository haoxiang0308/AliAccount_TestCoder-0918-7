use serde::{Serialize, Deserialize};
use std::fs::File;
use std::io::Write;
use rand::Rng;

#[derive(Serialize, Deserialize)]
struct User {
    name: String,
    age: u32,
}

fn main() {
    // Создаем экземпляр структуры User
    let user = User {
        name: String::from("John Doe"),
        age: 30,
    };

    // Генерируем случайное имя файла
    let mut rng = rand::thread_rng();
    let random_filename = format!("user_data_{}.json", rng.gen::<u32>());
    
    // Сериализуем структуру в JSON
    let json_data = serde_json::to_string(&user).expect("Ошибка сериализации");
    
    // Создаем и записываем данные в файл
    let mut file = File::create(&random_filename).expect("Ошибка создания файла");
    file.write_all(json_data.as_bytes()).expect("Ошибка записи в файл");
    
    println!("Структура User сохранена в файл: {}", random_filename);
}
