# Fix Apache SSL Disabled Flag (chat)

HTTPS fails on `chat.internal` because **`SSLEngine off`** is set in `/etc/apache2/sites-enabled/fixssl-chat.conf`. Change it to **`SSLEngine on`**.
