# Fix Apache SSL Disabled Flag (flags)

HTTPS fails on `flags.internal` because **`SSLEngine off`** is set in `/etc/apache2/sites-enabled/fixssl-flags.conf`. Change it to **`SSLEngine on`**.
