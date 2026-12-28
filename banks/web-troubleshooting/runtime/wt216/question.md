# Fix Apache SSL Disabled Flag (cms)

HTTPS fails on `cms.internal` because **`SSLEngine off`** is set in `/etc/apache2/sites-enabled/fixssl-cms.conf`. Change it to **`SSLEngine on`**.
