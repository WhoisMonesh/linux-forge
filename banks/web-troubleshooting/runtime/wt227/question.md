# Fix Apache SSL Disabled Flag (feed)

Production incident on **`feed`**: `/etc/apache2/sites-enabled/fixssl-feed.conf` contains a misconfiguration (`SSLEngine off`). Diagnose and repair it to `SSLEngine on`.
