# Fix Apache SSL Disabled Flag (fraud)

HTTPS fails on `fraud.internal` because **`SSLEngine off`** is set in `/etc/apache2/sites-enabled/fixssl-fraud.conf`. Change it to **`SSLEngine on`**.
