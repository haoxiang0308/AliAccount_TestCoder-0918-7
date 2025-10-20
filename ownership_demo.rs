// Rust所有权概念演示

fn main() {
    // 1. 基本所有权转移
    println!("=== 基本所有权转移 ===");
    let s1 = String::from("hello");
    let s2 = s1;  // s1的所有权转移到s2，s1不再有效
    // println!("{}", s1);  // 这行会报错，因为s1的所有权已经被转移
    println!("s2: {}", s2);

    // 2. 函数参数的所有权
    println!("\n=== 函数参数的所有权 ===");
    let s3 = String::from("world");
    take_ownership(s3);  // s3的所有权转移到函数内部
    // println!("{}", s3);  // 这行会报错
    
    let x = 5;
    make_copy(x);  // 对于Copy类型的值，会进行复制而不是移动
    println!("x is still available: {}", x);  // 这行可以正常运行

    // 3. 函数返回值的所有权
    println!("\n=== 函数返回值的所有权 ===");
    let s4 = gives_ownership();  // 函数返回值的所有权转移给s4
    let s5 = String::from("test");
    let s6 = takes_and_gives_back(s5);  // s5的所有权转移给函数，然后返回值的所有权转移给s6
    println!("s4: {}, s6: {}", s4, s6);

    // 4. 引用和借用
    println!("\n=== 引用和借用 ===");
    let s7 = String::from("hello");
    let len = calculate_length(&s7);  // 使用引用，不转移所有权
    println!("The length of '{}' is {}.", s7, len);

    // 5. 可变引用
    println!("\n=== 可变引用 ===");
    let mut s8 = String::from("hello");
    println!("Before change: {}", s8);
    change(&mut s8);  // 使用可变引用
    println!("After change: {}", s8);
}

// 函数获取所有权
fn take_ownership(some_string: String) {
    println!("Received string: {}", some_string);
} // some_string在这里离开作用域并被丢弃

// 函数进行复制（适用于Copy类型）
fn make_copy(some_integer: i32) {
    println!("Received integer: {}", some_integer);
} // some_integer在这里离开作用域，但因为是Copy类型，所以不会影响原变量

// 函数返回值，转移所有权
fn gives_ownership() -> String {
    let some_string = String::from("hello from function");
    some_string  // 返回值的所有权转移给调用者
}

// 函数接收并返回所有权
fn takes_and_gives_back(a_string: String) -> String {
    a_string  // 接收所有权，然后将其返回
}

// 使用引用计算长度，不获取所有权
fn calculate_length(s: &String) -> usize {
    s.len()  // 使用引用，不获取所有权
} // 引用s离开作用域，但不丢弃引用的值

// 使用可变引用修改字符串
fn change(some_string: &mut String) {
    some_string.push_str(", world!");
}