# Fix Apache SSL Disabled Flag (grpc)

HTTPS fails on `grpc.internal` because **`SSLEngine off`** is set in `/etc/apache2/sites-enabled/fixssl-grpc.conf`. Change it to **`SSLEngine on`**.
