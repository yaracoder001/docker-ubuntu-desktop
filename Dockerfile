FROM dorowu/ubuntu-desktop-lxde-vnc:latest

# نصب ابزار socat برای هدایت ترافیک پورت 10000 رندر به پورت 80 داخلی کانتینر
RUN apt-get update && \
    apt-get install -y --no-install-recommends socat && \
    rm -rf /var/lib/apt/lists/*

# تنظیم متغیرهای محیطی پیش‌فرض برای مصرف رم کمتر در رندر
ENV RESOLUTION=1024x768
ENV VNC_PASSWORD=123456
ENV PORT=10000

# معرفی پورت 10000 به رندر
EXPOSE 10000

# اجرای همزمان هدایت‌کننده پورت و اسکریپت اصلی دسکتاپ
CMD ["/bin/bash", "-c", "socat TCP-LISTEN:${PORT:-10000},fork,reuseaddr TCP:127.0.0.1:80 & exec /startup.sh"]
