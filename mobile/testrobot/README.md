# Mobile Automation Project: Minimal-Todo App

โปรเจกต์ทดสอบอัตโนมัติสำหรับแอปพลิเคชัน Minimal-Todo โดยใช้ Robot Framework และ Appium

## 📋 Test Coverage (Mobile)
| ID | Test Case | Description |
| :--- | :--- | :--- |
| MOB-01 | Create Task with Reminder | สร้าง Task ใหม่พร้อมเปิดการแจ้งเตือน |
| MOB-02 | Create Task (Empty Title) | ตรวจสอบกรณีไม่ใส่ชื่อ Task (Negative Case) |
| MOB-03 | Edit Existing Task | ทดสอบการแก้ไขชื่อรายการเดิม |
| MOB-04 | Delete Task by Swipe | ทดสอบการลบรายการด้วยการ Swipe |
| MOB-05 | App Settings (Theme) | ทดสอบการเข้าถึงเมนูเปลี่ยน Theme |

---

## 🛠️ Prerequisites
- Python 3.x
- Appium Server
- Android Emulator / Real Device
- Robot Framework & Libraries

## 🚀 Getting Started

### 1. Install Dependencies
```bash
pip install -r requirements.txt


# Install dependencies

pip install -r requirements.txt

# Run the appium

appium --address 127.0.0.1 --port 4723 --base-path /wd/hub

# Run the test
python -m robot.run -L TRACE -d results -v ENV:max testcases/

# Run Command   * ต้องรัน real device set in \resources\settings\device_max.yaml
python -m robot.run -L TRACE -d result -v ENV:max testcases/tc_ttb_01.robot
