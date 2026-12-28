# Fix Apache SSL Disabled Flag (events)

HTTPS fails on `events.internal` because **`SSLEngine off`** is set in `/etc/apache2/sites-enabled/fixssl-events.conf`. Change it to **`SSLEngine on`**.
