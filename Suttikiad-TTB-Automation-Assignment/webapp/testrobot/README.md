# Web / API / Python exercises (Robot Framework)

## ติดตั้ง
```bash
pip install -r requirements.txt
```

## รันทั้งหมด
```bash
robot -d results testcase
```

## รันทีละไฟล์
```bash
robot -d results testcase/tc_num_01.robot              # ข้อ 1
robot -d results testcase/tc_num_02_Login.robot        # ข้อ 2 (ต้องมี Chrome)
robot -d results testcase/tc_num_03_get_user_profile.robot   # ข้อ 3
robot -d results testcase/tc_num_06_simple_cipher.robot      # ข้อ 6
```

## ตัวเลือก
- รัน Chrome แบบไม่เปิดหน้าต่าง (ใช้บน Jenkins): `robot -v BROWSER:headlesschrome -d results testcase`
- ข้อ 3 (reqres.in): ถ้าได้ error 401/403 ให้สมัคร API key ฟรีที่ https://app.reqres.in แล้วตั้งค่า
  - Windows (PowerShell): `$env:REQRES_API_KEY="your-key"`
  - Mac/Linux: `export REQRES_API_KEY=your-key`

## ข้อ 6 รันด้วย Python ตรง ๆ
```bash
python lib/simple_cipher.py      # แสดงผล TRYME
```
