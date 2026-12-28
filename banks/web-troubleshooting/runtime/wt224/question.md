# Fix Apache SSL Disabled Flag (erp)

HTTPS fails on `erp.internal` because **`SSLEngine off`** is set in `/etc/apache2/sites-enabled/fixssl-erp.conf`. Change it to **`SSLEngine on`**.
