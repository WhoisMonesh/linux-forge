# Fix Apache SSL Disabled Flag (checkout)

HTTPS fails on `checkout.internal` because **`SSLEngine off`** is set in `/etc/apache2/sites-enabled/fixssl-checkout.conf`. Change it to **`SSLEngine on`**.
