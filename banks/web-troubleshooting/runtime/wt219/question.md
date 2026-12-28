# Fix Apache SSL Disabled Flag (dashboard)

Production incident on **`dashboard`**: `/etc/apache2/sites-enabled/fixssl-dashboard.conf` contains a misconfiguration (`SSLEngine off`). Diagnose and repair it to `SSLEngine on`.
