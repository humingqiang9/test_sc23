fn max(a: i32, b: i32) i32 {
    if (a > b) return a;
    return b;
}

test "max function" {
    try testing.expect(max(5, 10) == 10);
    try testing.expect(max(20, 15) == 20);
    try testing.expect(max(-5, -10) == -5);
}