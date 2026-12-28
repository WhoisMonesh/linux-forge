# Fix Apache SSL Disabled Flag (feed)

HTTPS fails on `feed.internal` because **`SSLEngine off`** is set in `/etc/apache2/sites-enabled/fixssl-feed.conf`. Change it to **`SSLEngine on`**.
