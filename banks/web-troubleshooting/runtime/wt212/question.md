# Fix Apache SSL Disabled Flag (catalog)

Production incident on **`catalog`**: `/etc/apache2/sites-enabled/fixssl-catalog.conf` contains a misconfiguration (`SSLEngine off`). Diagnose and repair it to `SSLEngine on`.
