# Fix Apache SSL Disabled Flag (billing)

HTTPS fails on `billing.internal` because **`SSLEngine off`** is set in `/etc/apache2/sites-enabled/fixssl-billing.conf`. Change it to **`SSLEngine on`**.
