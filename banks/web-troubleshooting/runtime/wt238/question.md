# Fix Apache SSL Disabled Flag (helpdesk)

HTTPS fails on `helpdesk.internal` because **`SSLEngine off`** is set in `/etc/apache2/sites-enabled/fixssl-helpdesk.conf`. Change it to **`SSLEngine on`**.
