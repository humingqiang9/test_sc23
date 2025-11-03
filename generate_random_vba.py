import random
import string
import os

def generate_random_filename(extension=".vba"):
    """生成随机文件名"""
    letters = string.ascii_lowercase + string.digits
    random_name = ''.join(random.choice(letters) for i in range(8))
    return random_name + extension

def copy_vba_code_to_random_file():
    # 读取原始VBA代码
    with open('/workspace/VBA_FillCells.bas', 'r', encoding='utf-8') as f:
        vba_code = f.read()
    
    # 生成随机文件名
    random_filename = generate_random_filename(".vba")
    random_filepath = os.path.join('/workspace', random_filename)
    
    # 将VBA代码写入随机命名的文件
    with open(random_filepath, 'w', encoding='utf-8') as f:
        f.write(vba_code)
    
    print(f"VBA代码已保存到随机命名的文件: {random_filepath}")
    return random_filepath

if __name__ == "__main__":
    copy_vba_code_to_random_file()