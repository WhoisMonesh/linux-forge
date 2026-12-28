# Fix Apache SSL Disabled Flag (files)

HTTPS fails on `files.internal` because **`SSLEngine off`** is set in `/etc/apache2/sites-enabled/fixssl-files.conf`. Change it to **`SSLEngine on`**.
