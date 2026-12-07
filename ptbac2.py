#!/usr/bin/env python3
"""Câu 5 - ĐỀ 1: Giải phương trình bậc 2: ax² + bx + c = 0"""
import math


def giai_phuong_trinh_bac_2(a, b, c):
    """Trả về chuỗi mô tả nghiệm của phương trình ax² + bx + c = 0."""
    if a == 0:
        # Trở thành phương trình bậc nhất: bx + c = 0
        if b == 0:
            return "Vô số nghiệm" if c == 0 else "Phương trình vô nghiệm"
        return f"Phương trình bậc nhất: x = {-c / b:g}"

    delta = b * b - 4 * a * c

    if delta > 0:
        x1 = (-b + math.sqrt(delta)) / (2 * a)
        x2 = (-b - math.sqrt(delta)) / (2 * a)
        return f"Phương trình có 2 nghiệm phân biệt:\n  x1 = {x1:g}\n  x2 = {x2:g}"
    if delta == 0:
        return f"Phương trình có nghiệm kép: x = {-b / (2 * a):g}"

    return "Phương trình vô nghiệm (trên tập số thực)"


def main():
    try:
        a = float(input("Nhập a: "))
        b = float(input("Nhập b: "))
        c = float(input("Nhập c: "))
    except ValueError:
        print("Lỗi: a, b, c phải là số!")
        return

    print(f"Phương trình: {a:g}x² + {b:g}x + {c:g} = 0")
    print(giai_phuong_trinh_bac_2(a, b, c))


if __name__ == "__main__":
    main()
