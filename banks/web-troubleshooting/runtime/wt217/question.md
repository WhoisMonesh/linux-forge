# Fix Apache SSL Disabled Flag (config)

HTTPS fails on `config.internal` because **`SSLEngine off`** is set in `/etc/apache2/sites-enabled/fixssl-config.conf`. Change it to **`SSLEngine on`**.
