# Fix Apache SSL Disabled Flag (dashboard)

HTTPS fails on `dashboard.internal` because **`SSLEngine off`** is set in `/etc/apache2/sites-enabled/fixssl-dashboard.conf`. Change it to **`SSLEngine on`**.
