# Fix Apache SSL Disabled Flag (identity)

Production incident on **`identity`**: `/etc/apache2/sites-enabled/fixssl-identity.conf` contains a misconfiguration (`SSLEngine off`). Diagnose and repair it to `SSLEngine on`.
