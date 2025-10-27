// Определение структуры пользователя
#[derive(Debug)]
struct User {
    name: String,
    age: u32,
}

fn main() {
    // Создание экземпляра структуры
    let user = User {
        name: String::from("Алексей"),
        age: 30,
    };
    
    // Генерация случайного имени файла
    use std::fs::File;
    use std::io::Write;
    use rand::Rng;
    
    let mut rng = rand::thread_rng();
    let random_filename = format!("user_data_{}.txt", rng.gen::<u32>());
    
    // Запись информации о пользователе в файл
    let mut file = File::create(&random_filename).expect("Не удалось создать файл");
    writeln!(file, "Имя: {}", user.name).expect("Не удалось записать имя");
    writeln!(file, "Возраст: {}", user.age).expect("Не удалось записать возраст");
    
    println!("Данные пользователя сохранены в файл: {}", random_filename);
    println!("{:?}", user);
}