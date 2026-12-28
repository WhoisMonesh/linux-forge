# Fix Apache SSL Disabled Flag (hr)

HTTPS fails on `hr.internal` because **`SSLEngine off`** is set in `/etc/apache2/sites-enabled/fixssl-hr.conf`. Change it to **`SSLEngine on`**.
