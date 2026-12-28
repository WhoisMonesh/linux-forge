# Fix Apache SSL Disabled Flag (accounts)

HTTPS fails on `accounts.internal` because **`SSLEngine off`** is set in `/etc/apache2/sites-enabled/fixssl-accounts.conf`. Change it to **`SSLEngine on`**.
