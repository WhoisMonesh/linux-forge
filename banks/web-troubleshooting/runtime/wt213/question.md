# Fix Apache SSL Disabled Flag (cdn)

Production incident on **`cdn`**: `/etc/apache2/sites-enabled/fixssl-cdn.conf` contains a misconfiguration (`SSLEngine off`). Diagnose and repair it to `SSLEngine on`.
