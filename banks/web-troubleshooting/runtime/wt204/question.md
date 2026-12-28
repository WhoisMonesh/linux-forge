# Fix Apache SSL Disabled Flag (api)

Production incident on **`api`**: `/etc/apache2/sites-enabled/fixssl-api.conf` contains a misconfiguration (`SSLEngine off`). Diagnose and repair it to `SSLEngine on`.
