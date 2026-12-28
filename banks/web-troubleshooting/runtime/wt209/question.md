# Fix Apache SSL Disabled Flag (blog)

HTTPS fails on `blog.internal` because **`SSLEngine off`** is set in `/etc/apache2/sites-enabled/fixssl-blog.conf`. Change it to **`SSLEngine on`**.
