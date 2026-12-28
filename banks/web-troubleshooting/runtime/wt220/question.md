# Fix Apache SSL Disabled Flag (data)

HTTPS fails on `data.internal` because **`SSLEngine off`** is set in `/etc/apache2/sites-enabled/fixssl-data.conf`. Change it to **`SSLEngine on`**.
