// Определение структуры User с полями имя и возраст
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

    println!("User created - Name: {}, Age: {}", user.name, user.age);
}