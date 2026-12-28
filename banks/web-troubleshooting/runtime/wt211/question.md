# Fix Apache SSL Disabled Flag (cart)

HTTPS fails on `cart.internal` because **`SSLEngine off`** is set in `/etc/apache2/sites-enabled/fixssl-cart.conf`. Change it to **`SSLEngine on`**.
