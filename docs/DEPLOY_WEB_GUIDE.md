# دليل نشر تطبيق كيان على kayan.rukn-eltatawer.com

## ما تحتاجه قبل البدء

- صلاحية الوصول لسيرفر `rukn-eltatawer.com` (SSH أو cPanel)
- ملف ZIP: `dist/kayan-admin-web-kayan.rukn-eltatawer.com.zip`

---

## الطريقة الأولى: VPS بـ SSH (الأكثر شيوعاً)

### الخطوة 1 — اتصل بالسيرفر

```bash
ssh root@your-server-ip
# أو
ssh ubuntu@your-server-ip
```

### الخطوة 2 — أنشئ مجلد التطبيق

```bash
sudo mkdir -p /var/www/kayan
sudo chown -R www-data:www-data /var/www/kayan
```

### الخطوة 3 — ارفع الملفات

**من جهازك المحلي** (في terminal جديد):

```bash
# ارفع ملف الـ ZIP
scp dist/kayan-admin-web-kayan.rukn-eltatawer.com.zip root@your-server-ip:/tmp/

# على السيرفر: استخرجه
ssh root@your-server-ip
cd /tmp
unzip kayan-admin-web-kayan.rukn-eltatawer.com.zip
cp -r web/* /var/www/kayan/
```

### الخطوة 4 — ثبّت nginx (إذا لم يكن مثبتاً)

```bash
sudo apt update
sudo apt install -y nginx
```

### الخطوة 5 — اضبط nginx لـ kayan.rukn-eltatawer.com

```bash
sudo nano /etc/nginx/sites-available/kayan
```

الصق هذا الكود:

```nginx
server {
    listen 80;
    server_name kayan.rukn-eltatawer.com;

    root /var/www/kayan;
    index index.html;

    location / {
        try_files $uri $uri/ /index.html;
    }

    location ~* \.(js|css|woff2?|ttf|otf|png|jpg|webp|svg|ico)$ {
        expires 1y;
        add_header Cache-Control "public, immutable";
    }

    gzip on;
    gzip_types text/plain text/css application/javascript;
}
```

احفظ: `Ctrl+X` ثم `Y` ثم `Enter`

### الخطوة 6 — فعّل الموقع

```bash
sudo ln -s /etc/nginx/sites-available/kayan /etc/nginx/sites-enabled/
sudo nginx -t          # تحقق من صحة الإعدادات
sudo systemctl reload nginx
```

### الخطوة 7 — افتح المتصفح

```
http://kayan.rukn-eltatawer.com/
```

---

## الطريقة الثانية: cPanel (استضافة مشتركة)

### الخطوة 1 — أنشئ Subdomain

1. افتح cPanel
2. ابحث عن **Subdomains**
3. أضف `kayan` تحت نطاق `rukn-eltatawer.com`
4. اضبط **Document Root** على: `public_html/kayan`

### الخطوة 2 — ارفع الملفات

1. افتح **File Manager** في cPanel
2. انتقل إلى `public_html/kayan`
3. ارفع ملف الـ ZIP
4. استخرجه (Extract)
5. تأكد أن `index.html` موجود مباشرة في `public_html/kayan/`

### الخطوة 3 — اضبط .htaccess (لـ Apache)

في مجلد `public_html/kayan`، أنشئ ملف `.htaccess`:

```apache
Options -MultiViews
RewriteEngine On
RewriteCond %{REQUEST_FILENAME} !-f
RewriteRule ^ index.html [QSA,L]
```

---

## تفعيل HTTPS (موصى به جداً)

### للـ VPS

```bash
sudo apt install -y certbot python3-certbot-nginx
sudo certbot --nginx -d kayan.rukn-eltatawer.com
```

اتبع التعليمات، أدخل بريدك الإلكتروني.  
سيُجدِّد الشهادة تلقائياً كل 90 يوم.

### للـ cPanel

افتح **SSL/TLS** في cPanel ← **AutoSSL** ← فعّله على `kayan.rukn-eltatawer.com`.

---

## الوصول للوحة الإدارة

بعد الرفع الناجح:

| الرابط | الوصف |
|--------|-------|
| `http://kayan.rukn-eltatawer.com/` | الصفحة الرئيسية |
| `http://kayan.rukn-eltatawer.com/#/admin` | لوحة الإدارة مباشرة |

**بيانات الدخول (Demo):**
- المستخدم: `admin`
- كلمة السر: `kayan@admin`

> ⚠️ قبل الإطلاق الحقيقي: استبدل بيانات الدخول بـ Firebase Auth الحقيقي.

---

## التحقق من نجاح النشر

```bash
# اختبر الاستجابة
curl -I http://kayan.rukn-eltatawer.com/

# يجب أن ترى: HTTP/1.1 200 OK
```

---

## أسئلة شائعة

**س: الصفحة تُعطي 404 عند الانتقال لصفحة داخلية؟**  
ج: تأكد من إعداد `try_files` في nginx أو `.htaccess` في Apache.

**س: هل يعمل التطبيق بدون إنترنت؟**  
ج: لا — يحتاج إنترنت لتحميل الصور والخطوط من CDN.

**س: كيف أُحدّث التطبيق لاحقاً؟**  
ج: أعِد بناءه (`flutter build web --release`) وارفع محتويات `build/web/` من جديد.
