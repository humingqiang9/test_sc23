# 自动生成的重复代码文件

import std/strutils

# 使用宏生成重复的函数
# 生成10个重复的函数
proc exampleFunc0() =
  echo "Example function 0"

proc exampleFunc1() =
  echo "Example function 1"

proc exampleFunc2() =
  echo "Example function 2"

proc exampleFunc3() =
  echo "Example function 3"

proc exampleFunc4() =
  echo "Example function 4"

proc exampleFunc5() =
  echo "Example function 5"

proc exampleFunc6() =
  echo "Example function 6"

proc exampleFunc7() =
  echo "Example function 7"

proc exampleFunc8() =
  echo "Example function 8"

proc exampleFunc9() =
  echo "Example function 9"

# 使用宏生成重复语句的示例（在编译时展开）
template repeatCode(times: int, body: untyped): untyped =
  for _ in 0..<times:
    body

# 使用示例
proc demonstrateRepeatedCode() =
  repeatCode(5):
    echo "This line will be repeated"
