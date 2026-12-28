# Fix Apache SSL Disabled Flag (downloads)

Production incident on **`downloads`**: `/etc/apache2/sites-enabled/fixssl-downloads.conf` contains a misconfiguration (`SSLEngine off`). Diagnose and repair it to `SSLEngine on`.
