🚀 دليل تشغيل التطبيق المُحاوَر (Dockerized Node.js App)

مرحباً بك،
تم إعداد ملفات المشروع وتحويلها بالكامل إلى صورة Docker احترافية وجاهزة للتشغيل على أي بيئة عمل.

📦 محتويات التسليم

server.js

package.json

Dockerfile

README.md (هذا الدليل)

🛠️ متطلبات التشغيل

يجب تثبيت Docker على جهازك (Host Machine).

1️⃣ بناء صورة Docker (How to Build the Image)

نفّذ الأمر التالي داخل المجلد الذي يحتوي على ملف Dockerfile:

docker build -t yourapp .


ملاحظة: تم تسمية الصورة باسم yourapp كما هو مطلوب.

2️⃣ تشغيل الحاوية (How to Run the Container)

لتشغيل التطبيق في الخلفية وربط المنفذ 8080:

docker run -d -p 8080:8080 --name yourapp yourapp

3️⃣ التحقق من عمل التطبيق (Verification)
✔ المتصفح:

افتح الرابط:

http://localhost:8080

✔ الطرفية (Terminal):
curl http://localhost:8080


النتيجة المتوقعة:

Hello from Dockerized Node.js!

4️⃣ متغيرات البيئة (Environment Variables)

التطبيق يعتمد على متغير بيئة واحد:

المتغير	الوصف	القيمة الافتراضية
PORT	المنفذ الذي يستمع عليه التطبيق	8080
مثال تشغيل التطبيق على منفذ مختلف (9000):
docker run -d -p 9000:9000 -e PORT=9000 --name custom-app-9000 yourapp

5️⃣ إيقاف وإزالة الحاوية (Cleanup)
docker stop yourapp && docker rm yourapp

🎯 تم!
