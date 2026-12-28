# Fix Apache SSL Disabled Flag (docs)

Production incident on **`docs`**: `/etc/apache2/sites-enabled/fixssl-docs.conf` contains a misconfiguration (`SSLEngine off`). Diagnose and repair it to `SSLEngine on`.
