# Fix Apache SSL Disabled Flag (admin)

HTTPS fails on `admin.internal` because **`SSLEngine off`** is set in `/etc/apache2/sites-enabled/fixssl-admin.conf`. Change it to **`SSLEngine on`**.
