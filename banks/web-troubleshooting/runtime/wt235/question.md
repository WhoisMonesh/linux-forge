# Fix Apache SSL Disabled Flag (geo)

Production incident on **`geo`**: `/etc/apache2/sites-enabled/fixssl-geo.conf` contains a misconfiguration (`SSLEngine off`). Diagnose and repair it to `SSLEngine on`.
