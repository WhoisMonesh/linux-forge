# Fix Apache SSL Disabled Flag (booking)

HTTPS fails on `booking.internal` because **`SSLEngine off`** is set in `/etc/apache2/sites-enabled/fixssl-booking.conf`. Change it to **`SSLEngine on`**.
