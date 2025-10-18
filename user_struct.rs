#[derive(Debug)]
struct User {
    name: String,
    age: u32,
}

// Это Rust-код, который создает структуру User и сохраняет данные в файл со случайным именем
// Для компиляции и запуска этого кода необходим установленный Rust compiler (rustc)
// Компиляция: rustc user_struct.rs
// Запуск: ./user_struct (на Linux/Mac) или ./user_struct.exe (на Windows)

use std::time::{SystemTime, UNIX_EPOCH};

fn main() {
    use std::fs::File;
    use std::io::Write;
    
    // Создаем экземпляр структуры User
    let user = User {
        name: String::from("John Doe"),
        age: 30,
    };
    
    // Генерируем "случайное" имя файла на основе текущего времени
    let since_the_epoch = SystemTime::now()
        .duration_since(UNIX_EPOCH)
        .expect("Time went backwards");
    let timestamp = since_the_epoch.as_secs();
    let random_filename = format!("user_data_{}.txt", timestamp);
    
    // Открываем файл для записи
    let mut file = File::create(&random_filename).expect("Не удалось создать файл");
    
    // Записываем данные пользователя в файл
    writeln!(file, "Name: {}", user.name).expect("Не удалось записать имя");
    writeln!(file, "Age: {}", user.age).expect("Не удалось записать возраст");
    
    println!("Данные пользователя сохранены в файл: {}", random_filename);
}