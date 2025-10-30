fn main() {
    // 基本所有权示例
    println!("=== 基本所有权示例 ===");
    
    // 创建一个字符串
    let s1 = String::from("hello");
    println!("s1: {}", s1);
    
    // 将s1移动到s2 - s1的所有权被转移
    let s2 = s1;  // 这里s1的所有权被移动到s2，s1不再有效
    // println!("s1: {}", s1);  // 这行代码会报错，因为s1不再有效
    println!("s2: {}", s2);
    
    // 函数所有权示例
    println!("\n=== 函数所有权示例 ===");
    let s3 = String::from("world");
    takes_ownership(s3);  // s3的所有权被转移到函数中
    // println!("s3: {}", s3);  // 这行代码会报错，因为s3的所有权已经被转移
    
    let x = 5;
    makes_copy(x);  // x是Copy类型，值被复制而不是移动
    println!("x after makes_copy: {}", x);  // 这行代码有效，因为x是Copy类型
    
    // 返回值和作用域示例
    println!("\n=== 返回值和作用域示例 ===");
    let s4 = gives_ownership();  // 函数返回所有权给s4
    println!("s4: {}", s4);
    
    let s5 = String::from("hello again");
    let s6 = takes_and_gives_back(s5);  // 转移s5的所有权，然后返回新值的所有权给s6
    println!("s6: {}", s6);
    
    // 引用和借用示例
    println!("\n=== 引用和借用示例 ===");
    let s7 = String::from("hello reference");
    let len = calculate_length(&s7);  // 传递s7的引用，不转移所有权
    println!("The length of '{}' is {}.", s7, len);
    
    // 可变引用示例
    println!("\n=== 可变引用示例 ===");
    let mut s8 = String::from("hello");
    println!("Before change: {}", s8);
    change(&mut s8);  // 传递可变引用
    println!("After change: {}", s8);
}

// 这个函数获取String的所有权
fn takes_ownership(some_string: String) {
    println!("Received string: {}", some_string);
    // some_string在这里离开作用域，其值被删除
}

// 这个函数接收一个Copy类型的值
fn makes_copy(some_integer: i32) {
    println!("Received integer: {}", some_integer);
    // some_integer在这里离开作用域，但因为i32是Copy类型，所以不会有影响
}

// 这个函数返回String的所有权
fn gives_ownership() -> String {
    let some_string = String::from("hello from function");
    some_string  // 返回String的所有权
}

// 这个函数接收String的所有权并返回所有权
fn takes_and_gives_back(a_string: String) -> String {
    a_string  // 返回传入的String的所有权
}

// 这个函数接收一个String的引用，不获取所有权
fn calculate_length(s: &String) -> usize {
    s.len()  // 返回字符串长度，不获取所有权
}

// 这个函数接收一个可变引用并修改它
fn change(some_string: &mut String) {
    some_string.push_str(", world!");
}