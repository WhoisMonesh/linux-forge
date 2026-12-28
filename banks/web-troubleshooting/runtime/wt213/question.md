# Fix Apache SSL Disabled Flag (cdn)

HTTPS fails on `cdn.internal` because **`SSLEngine off`** is set in `/etc/apache2/sites-enabled/fixssl-cdn.conf`. Change it to **`SSLEngine on`**.
