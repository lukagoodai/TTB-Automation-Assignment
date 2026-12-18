# Mobile Automation: Minimal-Todo (Robot Framework + Appium)

ทดสอบแอป Minimal-Todo (ไฟล์ติดตั้ง: `resources/app-release.apk`)
รายการ test case ทั้งหมดอยู่ในไฟล์ `Test Coverage Mobile Automation - Minimal-Todo App.xlsx`

## Test cases ที่ทำ automation (ไฟล์ `testcases/tc_ttb_04.robot`)
| ID | ชื่อเทส |
|---|---|
| MOB-01 | Create Task |
| MOB-02 | Create Task with Reminder |
| MOB-03 | Create Task - Empty Title (negative) |
| MOB-04 | Edit Existing Task |
| MOB-05 | Delete Task by Swipe |
| MOB-06 | Undo Delete |
| MOB-07 | Turn On Night Mode |
| MOB-08 | Open About Page |

## สิ่งที่ต้องมี
- Python 3, Node.js + Appium server, Android SDK
- Android emulator หรือเครื่องจริง (เปิด USB debugging)

## วิธีรัน
```bash
pip install -r requirements.txt

# 1) เปิด emulator หรือเสียบเครื่องจริง แล้วเช็กชื่ออุปกรณ์
adb devices

# 2) เปิด Appium
appium --address 127.0.0.1 --port 4723 --base-path /wd/hub

# 3) รันเทส
robot -d results testcases
```
ถ้าชื่ออุปกรณ์ไม่ใช่ `emulator-5554` ให้ส่งชื่อที่ได้จาก `adb devices`:
```bash
robot -d results -v DEVICE_NAME:your-device-name testcases
```
เทสจะติดตั้ง APK ให้อัตโนมัติ และล้างข้อมูลแอปทุกครั้งที่เริ่มเทส
