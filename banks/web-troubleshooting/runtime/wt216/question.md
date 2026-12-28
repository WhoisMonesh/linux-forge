# Fix Apache SSL Disabled Flag (cms)

Production incident on **`cms`**: `/etc/apache2/sites-enabled/fixssl-cms.conf` contains a misconfiguration (`SSLEngine off`). Diagnose and repair it to `SSLEngine on`.
