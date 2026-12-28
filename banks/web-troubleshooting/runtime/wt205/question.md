# Fix Apache SSL Disabled Flag (assets)

HTTPS fails on `assets.internal` because **`SSLEngine off`** is set in `/etc/apache2/sites-enabled/fixssl-assets.conf`. Change it to **`SSLEngine on`**.
