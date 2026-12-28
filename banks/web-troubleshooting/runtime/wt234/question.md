# Fix Apache SSL Disabled Flag (gateway)

HTTPS fails on `gateway.internal` because **`SSLEngine off`** is set in `/etc/apache2/sites-enabled/fixssl-gateway.conf`. Change it to **`SSLEngine on`**.
