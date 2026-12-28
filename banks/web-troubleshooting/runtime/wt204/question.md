# Fix Apache SSL Disabled Flag (api)

HTTPS fails on `api.internal` because **`SSLEngine off`** is set in `/etc/apache2/sites-enabled/fixssl-api.conf`. Change it to **`SSLEngine on`**.
