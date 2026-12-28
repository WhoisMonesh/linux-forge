# Fix Apache SSL Disabled Flag (auth)

Production incident on **`auth`**: `/etc/apache2/sites-enabled/fixssl-auth.conf` contains a misconfiguration (`SSLEngine off`). Diagnose and repair it to `SSLEngine on`.
