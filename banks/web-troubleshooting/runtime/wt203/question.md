# Fix Apache SSL Disabled Flag (analytics)

HTTPS fails on `analytics.internal` because **`SSLEngine off`** is set in `/etc/apache2/sites-enabled/fixssl-analytics.conf`. Change it to **`SSLEngine on`**.
