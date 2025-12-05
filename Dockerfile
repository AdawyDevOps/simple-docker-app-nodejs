# استخدام صورة Node.js رسمية بحجم صغير
FROM node:18-alpine

# تعيين مجلد العمل
WORKDIR /usr/src/app

# نسخ ملفات الإعدادات (لتحسين سرعة البناء)
COPY package*.json ./

# تثبيت المكتبات
RUN npm install

# نسخ باقي ملفات التطبيق
COPY . .

# تعيين متغير البيئة الافتراضي للمنفذ
ENV PORT=8080

# كشف المنفذ
EXPOSE 8080

# أمر التشغيل عند بدء الحاوية
CMD ["npm", "start"]
