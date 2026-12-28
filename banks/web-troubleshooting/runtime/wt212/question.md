# Fix Apache SSL Disabled Flag (catalog)

HTTPS fails on `catalog.internal` because **`SSLEngine off`** is set in `/etc/apache2/sites-enabled/fixssl-catalog.conf`. Change it to **`SSLEngine on`**.
