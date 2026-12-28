# Fix Apache SSL Disabled Flag (docs)

HTTPS fails on `docs.internal` because **`SSLEngine off`** is set in `/etc/apache2/sites-enabled/fixssl-docs.conf`. Change it to **`SSLEngine on`**.
