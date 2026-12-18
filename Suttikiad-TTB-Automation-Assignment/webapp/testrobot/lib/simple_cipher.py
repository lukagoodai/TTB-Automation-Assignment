def simpleCipher(encrypted, k):
    """ถอดรหัส: แทนแต่ละตัวอักษรด้วยตัวที่ถอยหลังไป k ตำแหน่งบนวงล้อ A-Z (ทวนเข็มนาฬิกา)

    ตัวอย่าง: simpleCipher('VTAOG', 2) -> 'TRYME'
    """
    k = int(k)                      # Robot ส่งค่ามาเป็นข้อความ จึงแปลงเป็นตัวเลขก่อน
    result = ""
    for ch in encrypted:
        if "A" <= ch <= "Z":
            position = ord(ch) - ord("A")        # A=0, B=1, ... Z=25
            new_position = (position - k) % 26   # ถอยหลัง k แล้ววนกลับด้วย % 26
            result += chr(new_position + ord("A"))
        else:
            result += ch                         # ไม่ใช่ A-Z ปล่อยไว้เหมือนเดิม
    return result


if __name__ == "__main__":
    print(simpleCipher("VTAOG", 2))   # TRYME
