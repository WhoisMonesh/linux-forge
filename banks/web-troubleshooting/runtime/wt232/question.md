# Fix Apache SSL Disabled Flag (forum)

HTTPS fails on `forum.internal` because **`SSLEngine off`** is set in `/etc/apache2/sites-enabled/fixssl-forum.conf`. Change it to **`SSLEngine on`**.
