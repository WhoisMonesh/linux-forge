# Fix Apache SSL Disabled Flag (geo)

HTTPS fails on `geo.internal` because **`SSLEngine off`** is set in `/etc/apache2/sites-enabled/fixssl-geo.conf`. Change it to **`SSLEngine on`**.
