# Fix Apache SSL Disabled Flag (finance)

Production incident on **`finance`**: `/etc/apache2/sites-enabled/fixssl-finance.conf` contains a misconfiguration (`SSLEngine off`). Diagnose and repair it to `SSLEngine on`.
