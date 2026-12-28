# Fix Apache SSL Disabled Flag (auth)

HTTPS fails on `auth.internal` because **`SSLEngine off`** is set in `/etc/apache2/sites-enabled/fixssl-auth.conf`. Change it to **`SSLEngine on`**.
