# Fix Apache SSL Disabled Flag (audit)

Production incident on **`audit`**: `/etc/apache2/sites-enabled/fixssl-audit.conf` contains a misconfiguration (`SSLEngine off`). Diagnose and repair it to `SSLEngine on`.
