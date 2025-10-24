use std::fs::File;
use std::io::Write;
use serde::{Serialize, Deserialize};
use rand::{distributions::Alphanumeric, Rng};

// Определяем структуру User с полями имя и возраст
#[derive(Serialize, Deserialize, Debug)]
struct User {
    name: String,
    age: u32,
}

fn main() -> std::io::Result<()> {
    // Создаем экземпляр структуры User
    let user = User {
        name: String::from("Иван"),
        age: 30,
    };

    // Генерируем случайное имя файла
    let random_filename: String = rand::thread_rng()
        .sample_iter(&Alphanumeric)
        .take(10)
        .map(char::from)
        .collect();
    
    let filename = format!("{}.json", random_filename);
    
    // Сохраняем структуру в файл в формате JSON
    let json_data = serde_json::to_string(&user)?;
    let mut file = File::create(&filename)?;
    file.write_all(json_data.as_bytes())?;
    
    println!("Структура пользователя сохранена в файл: {}", filename);
    Ok(())
}