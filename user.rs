use std::fs::File;
use std::io::Write;
use serde::{Deserialize, Serialize};
use serde_json;

#[derive(Serialize, Deserialize, Debug)]
struct User {
    name: String,
    age: u32,
}

fn main() {
    // Создаем экземпляр структуры User
    let user = User {
        name: String::from("John"),
        age: 25,
    };

    // Сериализуем структуру в JSON
    let json_data = serde_json::to_string(&user).expect("Serialization failed");

    // Генерируем случайное имя файла
    let random_filename = format!("user_data_{}.json", generate_random_string(10));

    // Сохраняем в файл
    let mut file = File::create(&random_filename).expect("File creation failed");
    file.write_all(json_data.as_bytes()).expect("Write failed");
    
    println!("User data saved to file: {}", random_filename);
}

// Функция для генерации случайной строки
fn generate_random_string(length: usize) -> String {
    use std::time::{SystemTime, UNIX_EPOCH};
    use rand::{Rng, SeedableRng};
    use rand::rngs::StdRng;

    let seed = SystemTime::now()
        .duration_since(UNIX_EPOCH)
        .expect("Time went backwards")
        .as_secs();
    let mut rng = StdRng::seed_from_u64(seed);
    
    const CHARSET: &[u8] = b"abcdefghijklmnopqrstuvwxyz0123456789";
    (0..length)
        .map(|_| {
            let idx = rng.gen_range(0..CHARSET.len());
            CHARSET[idx] as char
        })
        .collect()
}