# Fix Apache SSL Disabled Flag (audit)

HTTPS fails on `audit.internal` because **`SSLEngine off`** is set in `/etc/apache2/sites-enabled/fixssl-audit.conf`. Change it to **`SSLEngine on`**.
