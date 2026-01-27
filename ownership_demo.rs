// Rust 所有权演示程序

fn main() {
    // 1. 基本所有权概念
    println!("=== 1. 基本所有权概念 ===");
    let s1 = String::from("hello");
    println!("s1: {}", s1);
    
    // 2. 移动语义（Move）
    println!("\n=== 2. 移动语义 ===");
    let s2 = s1;  // s1 的所有权移动到 s2
    // println!("s1: {}", s1);  // 这行会报错，因为 s1 已经失效
    println!("s2: {}", s2);
    
    // 3. 克隆语义
    println!("\n=== 3. 克隆语义 ===");
    let s3 = String::from("world");
    let s4 = s3.clone();  // 深拷贝，两个变量都有自己的数据
    println!("s3: {}", s3);
    println!("s4: {}", s4);
    
    // 4. 函数传递所有权
    println!("\n=== 4. 函数传递所有权 ===");
    let s5 = String::from("function");
    takes_ownership(s5);
    // println!("s5: {}", s5);  // 这行会报错
    
    // 5. 返回值转移所有权
    println!("\n=== 5. 返回值转移所有权 ===");
    let s6 = gives_ownership();
    println!("s6: {}", s6);
    
    // 6. 引用和借用
    println!("\n=== 6. 引用和借用 ===");
    let s7 = String::from("borrowing");
    let len = calculate_length(&s7);
    println!("字符串 '{}' 的长度是: {}", s7, len);
    println!("s7 仍然有效: {}", s7);
    
    // 7. 可变引用
    println!("\n=== 7. 可变引用 ===");
    let mut s8 = String::from("mutable");
    change_string(&mut s8);
    println!("修改后的 s8: {}", s8);
    
    // 8. 悬垂引用示例（注释掉以避免编译错误）
    println!("\n=== 8. 悬垂引用（已注释）===");
    println!("注意：以下代码会导致悬垂引用，已被注释");
    // let reference_to_nothing = dangle();
}

// 函数获取参数的所有权
fn takes_ownership(some_string: String) {
    println!("takes_ownership 获得所有权: {}", some_string);
    // some_string 在这里被销毁
}

// 函数返回所有权
fn gives_ownership() -> String {
    let some_string = String::from("returned");
    some_string  // 返回所有权
}

// 计算字符串长度（使用引用，不获取所有权）
fn calculate_length(s: &String) -> usize {
    s.len()
}

// 修改字符串内容（使用可变引用）
fn change_string(some_string: &mut String) {
    some_string.push_str(" - modified");
}

/*
// 悬垂引用示例（如果取消注释会导致编译错误）
fn dangle() -> &String {
    let s = String::from("hello");
    &s  // 返回局部变量的引用，会导致悬垂引用
}
*/