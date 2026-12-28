# Fix Apache SSL Disabled Flag (accounts)

Production incident on **`accounts`**: `/etc/apache2/sites-enabled/fixssl-accounts.conf` contains a misconfiguration (`SSLEngine off`). Diagnose and repair it to `SSLEngine on`.
