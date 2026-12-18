# TTB Test Automation Assignment

| ข้อ | งาน | อยู่ที่ไหน |
|---|---|---|
| 1 | หา duplicate ของ List A / List B | `webapp/testrobot/testcase/tc_num_01.robot` |
| 2 | ทดสอบหน้า Login (3 เคส) | `webapp/testrobot/testcase/tc_num_02_Login.robot` |
| 3 | ทดสอบ REST API GET (2 เคส) | `webapp/testrobot/testcase/tc_num_03_get_user_profile.robot` |
| 4 | Robot Framework + Appium (Minimal-Todo) | `mobile/testrobot/` |
| 5 | Jenkins pipeline | `Jenkinsfile` |
| 6 | simpleCipher (Python) | `webapp/testrobot/lib/simple_cipher.py` + `tc_num_06_simple_cipher.robot` |

## วิธีรัน (ย่อ)
```bash
cd webapp/testrobot
pip install -r requirements.txt
robot -d results testcase
```
รายละเอียดอยู่ใน README ของแต่ละโฟลเดอร์ (`webapp/testrobot/README.md`, `mobile/testrobot/README.md`)

## หมายเหตุ
- ข้อ 3: reqres.in ปัจจุบันอาจต้องใช้ API key ให้ตั้ง environment variable `REQRES_API_KEY` (ห้าม commit key ลง Git)
- ข้อ 4: ต้องมี Appium server และ Android emulator/เครื่องจริง
- ข้อ 5: Jenkins agent ต้องมี Python 3 และ Google Chrome
- ไฟล์โจทย์ต้นฉบับ: `TTB_Spark_Automation_Test_assignment.pdf`
