// Rust所有权概念演示
fn main() {
    // 1. 基本所有权示例
    println!("=== 基本所有权示例 ===");
    {
        let s1 = String::from("hello");  // s1拥有字符串的所有权
        let s2 = s1;  // s1的所有权转移到s2，s1不再有效
        // println!("{}", s1);  // 这行会报错，因为s1不再有效
        println!("s2 = {}", s2);
    }  // s2在这里离开作用域，内存被释放

    // 2. 函数中的所有权转移
    println!("\n=== 函数中的所有权转移 ===");
    let s3 = String::from("world");
    let len = calculate_length(s3);  // s3的所有权转移到函数中
    // println!("{}", s3);  // 这行会报错
    println!("Length = {}", len);

    // 3. 使用引用避免所有权转移
    println!("\n=== 使用引用避免所有权转移 ===");
    let s4 = String::from("Rust");
    let len2 = calculate_length_with_ref(&s4);  // 传递引用，不转移所有权
    println!("s4 = {}, Length = {}", s4, len2);  // s4仍然有效

    // 4. 可变引用
    println!("\n=== 可变引用 ===");
    let mut s5 = String::from("Hello");
    println!("Before modification: {}", s5);
    change_string(&mut s5);  // 传递可变引用
    println!("After modification: {}", s5);

    // 5. 借用规则演示
    println!("\n=== 借用规则演示 ===");
    borrowing_rules_demo();
}

// 函数获取所有权
fn calculate_length(s: String) -> usize {
    s.len()  // s在这里离开作用域，内存被释放
}

// 函数使用引用，不获取所有权
fn calculate_length_with_ref(s: &String) -> usize {
    s.len()  // s是引用，不拥有所有权，所以不会释放内存
}

// 修改通过可变引用传入的字符串
fn change_string(s: &mut String) {
    s.push_str(", world!");  // 使用可变引用修改字符串
}

// 演示借用规则
fn borrowing_rules_demo() {
    let mut s = String::from("hello");

    // 可以有多个不可变引用
    let r1 = &s;
    let r2 = &s;
    println!("r1: {}, r2: {}", r1, r2);

    // 但不能同时有可变和不可变引用
    let r3 = &mut s;
    // println!("r1: {}, r2: {}, r3: {}", r1, r2, r3);  // 这行会报错
    println!("r3: {}", r3);

    // 在可变引用结束后，可以再次创建不可变引用
    let r4 = &s;
    println!("r4: {}", r4);
}