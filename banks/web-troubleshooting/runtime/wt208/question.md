# Fix Apache SSL Disabled Flag (billing)

Production incident on **`billing`**: `/etc/apache2/sites-enabled/fixssl-billing.conf` contains a misconfiguration (`SSLEngine off`). Diagnose and repair it to `SSLEngine on`.
