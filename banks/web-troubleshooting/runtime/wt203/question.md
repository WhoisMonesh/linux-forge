# Fix Apache SSL Disabled Flag (analytics)

Production incident on **`analytics`**: `/etc/apache2/sites-enabled/fixssl-analytics.conf` contains a misconfiguration (`SSLEngine off`). Diagnose and repair it to `SSLEngine on`.
