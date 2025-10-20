use std::fs::File;
use std::io::Write;
use rand::Rng;

#[derive(Debug)]
struct User {
    name: String,
    age: u32,
}

fn main() -> std::io::Result<()> {
    // Создаем экземпляр структуры User
    let user = User {
        name: String::from("Alice"),
        age: 30,
    };

    // Генерируем случайное имя файла
    let mut rng = rand::thread_rng();
    let random_filename = format!("user_data_{}.txt", rng.gen::<u32>());
    
    // Открываем файл для записи
    let mut file = File::create(&random_filename)?;
    
    // Записываем данные в файл
    writeln!(file, "Name: {}", user.name)?;
    writeln!(file, "Age: {}", user.age)?;
    
    println!("User data saved to file: {}", random_filename);
    Ok(())
}