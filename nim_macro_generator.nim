import std/[macros, random, sequtils, strutils, times]

# 定义一个宏，用于生成重复的代码
macro generateRepeatedCode(count: static[int], code: untyped): untyped =
  ## 生成重复的代码块
  result = newStmtList()
  for i in 0..<count:
    # 创建一个新的代码块，其中包含当前迭代的索引
    let newCode = code.copy()
    # 将代码添加到结果中
    result.add(newCode)

# 生成重复的函数定义
macro generateRepeatedFunctions(funcNamePrefix: static[string], count: static[int]): untyped =
  result = newStmtList()
  for i in 0..<count:
    let funcName = ident(funcNamePrefix & $i)
    let body = newStmtList(
      newCall("echo", newStrLitNode("This is function " & funcNamePrefix & $i))
    )
    let funcDef = newProc(name = funcName, body = body)
    result.add(funcDef)

# 辅助过程，用于生成并保存重复代码到文件
proc generateAndSaveRepeatedCode(filename: string) =
  # 使用宏生成重复的代码
  echo "Generating repeated code to file: " & filename
  
  # 创建要写入文件的内容，包括宏的使用示例
  var fileContent = """
# 自动生成的重复代码文件

import std/strutils

# 使用宏生成重复的函数
"""
  
  # 添加一些使用宏的示例
  fileContent.add """
# 生成10个重复的函数
"""
  for i in 0..<10:
    fileContent.add("proc exampleFunc" & $i & "() =\n  echo \"Example function " & $i & "\"\n\n")
  
  fileContent.add """
# 使用宏生成重复语句的示例（在编译时展开）
template repeatCode(times: int, body: untyped): untyped =
  for _ in 0..<times:
    body

# 使用示例
proc demonstrateRepeatedCode() =
  repeatCode(5):
    echo "This line will be repeated"
"""
  
  # 写入文件
  writeFile(filename, fileContent)
  echo "Code saved to " & filename

# 主程序
when isMainModule:
  # 生成随机文件名
  random.randomize()
  let randomSuffix = random.rand(10000)
  let filename = "generated_code_" & $randomSuffix & ".nim"
  
  # 生成并保存代码
  generateAndSaveRepeatedCode(filename)
  
  # 也展示如何使用宏定义的示例
  echo "Macro generation completed!"