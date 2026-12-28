# Fix Apache SSL Disabled Flag (fraud)

Production incident on **`fraud`**: `/etc/apache2/sites-enabled/fixssl-fraud.conf` contains a misconfiguration (`SSLEngine off`). Diagnose and repair it to `SSLEngine on`.
