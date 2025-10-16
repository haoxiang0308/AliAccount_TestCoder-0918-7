import requests
import random
import string
import os

def generate_random_filename():
    """生成随机的.kt文件名"""
    random_chars = ''.join(random.choices(string.ascii_lowercase, k=10))
    return f"{random_chars}.kt"

def fetch_network_data():
    """发起网络请求获取数据"""
    try:
        response = requests.get("https://httpbin.org/get?simulated=kotlin_coroutine_request")
        response.raise_for_status()  # 检查请求是否成功
        return response.text
    except requests.exceptions.RequestException as e:
        print(f"网络请求失败: {e}")
        return f'{{"error": "{str(e)}"}}'

def save_network_response_to_random_kt_file():
    """发起网络请求并将响应保存到随机命名的.kt文件中"""
    print("发起网络请求...")
    
    # 获取网络响应
    response = fetch_network_data()
    
    # 生成随机文件名
    filename = generate_random_filename()
    filepath = f"/workspace/{filename}"
    
    # 保存响应到文件
    with open(filepath, 'w', encoding='utf-8') as f:
        f.write(response)
    
    print(f"网络响应已保存到文件: {filename}")
    print(f"完整路径: {filepath}")
    print(f"响应长度: {len(response)} 字符")

if __name__ == "__main__":
    save_network_response_to_random_kt_file()