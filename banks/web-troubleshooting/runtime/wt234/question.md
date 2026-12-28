# Fix Apache SSL Disabled Flag (gateway)

Production incident on **`gateway`**: `/etc/apache2/sites-enabled/fixssl-gateway.conf` contains a misconfiguration (`SSLEngine off`). Diagnose and repair it to `SSLEngine on`.
