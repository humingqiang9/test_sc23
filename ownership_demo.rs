// Rust 所有权（Ownership）概念演示
// 
// 所有权是 Rust 的核心特性，包含三个基本原则：
// 1. 每个值都有一个所有者（变量）
// 2. 同一时间只能有一个所有者
// 3. 当所有者离开作用域时，值会被自动清理（Drop）

fn main() {
    println!("=== Rust 所有权概念演示 ===\n");

    // === 1. 栈上数据（Copy类型）===
    println!("--- 1. 栈上数据（Copy类型）---");
    let x = 5;
    let y = x; // 整数实现了 Copy trait，数据被复制，x 仍然有效
    println!("x = {}, y = {}", x, y);
    println!("整数类型实现了 Copy，赋值时是深拷贝\n");

    // === 2. 堆上数据（String）===
    println!("--- 2. 堆上数据（String）---");
    let s1 = String::from("Hello, Rust!");
    let s2 = s1; // String 没有实现 Copy，发生移动（Move）
                 // s1 已经被移动，不能再使用！
    
    println!("s2 = {}", s2);
    // println!("s1 = {}", s1); // 这行会编译错误：value borrowed here after move
    
    println!("String 赋值时发生所有权移动，原变量失效\n");

    // === 3. 引用（ Borrowing）===
    println!("--- 3. 引用（Borrowing）---");
    let s3 = String::from(".borrowed");
    let len = calculate_length(&s3); // 借用引用，不获取所有权
    println!("字符串 '{}' 的长度是: {}", s3, len);
    println!("使用引用可以借用值而不获取所有权，原变量仍然有效\n");

    // === 4. 可变引用（Mutable Borrowing）===
    println!("--- 4. 可变引用（Mutable Borrowing）---");
    let mut s4 = String::from("Hello");
    change(&mut s4); // 可变引用
    println!("修改后的字符串: {}", s4);
    println!("可变引用允许修改值，但同一作用域内只能有一个可变引用\n");

    // === 5. 切片（Slice）===
    println!("--- 5. 切片（Slice）---");
    let word = "Hello, World!";
    let first_word = first_word(&word);
    println!("第一个单词: {}", first_word);
    println!("切片不获取所有权，只是引用数据的一部分\n");

    // === 6. 函数返回所有权 ===
    println!("--- 6. 函数返回所有权 ---");
    let s5 = String::from("owned");
    let (s5_returned, len) = owner_return(s5);
    println!("返回的所有者: {}", s5_returned);
    println!("长度: {}", len);
    println!("函数可以返回所有权或多个值\n");

    // === 7. 深拷贝（clone）===
    println!("--- 7. 深拷贝（clone）=== ");
    let s6 = String::from("clone me");
    let s7 = s6.clone(); // 显式深拷贝
    println!("s6 = {}", s6);
    println!("s7 = {}", s7);
    println!("使用 clone() 可以创建数据的完整副本，两个变量都有效\n");
}

// 计算字符串长度（通过引用借用）
fn calculate_length(s: &String) -> usize {
    s.len()
}

// 修改字符串（通过可变引用）
fn change(s: &mut String) {
    s.push_str(" World");
}

// 获取第一个单词（返回切片）
fn first_word(s: &str) -> &str {
    let bytes = s.as_bytes();
    for (i, &item) in bytes.iter().enumerate() {
        if item == b' ' {
            return &s[0..i];
        }
    }
    &s[..]
}

// 函数获取所有权并返回
fn owner_return(s: String) -> (String, usize) {
    (s, s.len())
}
