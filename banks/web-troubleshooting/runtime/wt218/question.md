# Fix Apache SSL Disabled Flag (crm)

HTTPS fails on `crm.internal` because **`SSLEngine off`** is set in `/etc/apache2/sites-enabled/fixssl-crm.conf`. Change it to **`SSLEngine on`**.
