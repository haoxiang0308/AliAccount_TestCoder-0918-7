// Определение структуры пользователя
#[derive(Debug, Clone)]
struct User {
    name: String,
    age: u32,
}

fn main() {
    // Создание экземпляра пользователя
    let user = User {
        name: String::from("John Doe"),
        age: 30,
    };
    
    // Вывод информации о пользователе
    println!("User: {:?}", user);
    
    // Сохранение в файл со случайным именем
    use std::fs::File;
    use std::io::Write;
    use std::time::{SystemTime, UNIX_EPOCH};
    
    // Генерация случайного имени файла на основе текущего времени
    let start = SystemTime::now();
    let since_the_epoch = start.duration_since(UNIX_EPOCH)
        .expect("Time went backwards");
    let random_filename = format!("user_data_{}.txt", since_the_epoch.as_nanos());
    
    let mut file = File::create(&random_filename)
        .expect("Unable to create file");
    
    writeln!(file, "Name: {}", user.name)
        .expect("Unable to write name");
    writeln!(file, "Age: {}", user.age)
        .expect("Unable to write age");
    
    println!("User data saved to file: {}", random_filename);
}