# Fix Apache SSL Disabled Flag (email)

HTTPS fails on `email.internal` because **`SSLEngine off`** is set in `/etc/apache2/sites-enabled/fixssl-email.conf`. Change it to **`SSLEngine on`**.
