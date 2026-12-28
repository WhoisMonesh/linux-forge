# Fix Apache SSL Disabled Flag (identity)

HTTPS fails on `identity.internal` because **`SSLEngine off`** is set in `/etc/apache2/sites-enabled/fixssl-identity.conf`. Change it to **`SSLEngine on`**.
