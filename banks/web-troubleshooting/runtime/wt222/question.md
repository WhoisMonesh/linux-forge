# Fix Apache SSL Disabled Flag (downloads)

HTTPS fails on `downloads.internal` because **`SSLEngine off`** is set in `/etc/apache2/sites-enabled/fixssl-downloads.conf`. Change it to **`SSLEngine on`**.
