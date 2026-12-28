# Fix Apache SSL Disabled Flag (finance)

HTTPS fails on `finance.internal` because **`SSLEngine off`** is set in `/etc/apache2/sites-enabled/fixssl-finance.conf`. Change it to **`SSLEngine on`**.
