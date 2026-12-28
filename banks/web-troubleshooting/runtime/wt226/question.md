# Fix Apache SSL Disabled Flag (export)

HTTPS fails on `export.internal` because **`SSLEngine off`** is set in `/etc/apache2/sites-enabled/fixssl-export.conf`. Change it to **`SSLEngine on`**.
