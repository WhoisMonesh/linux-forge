# Fix Apache SSL Disabled Flag (checkout)

Production incident on **`checkout`**: `/etc/apache2/sites-enabled/fixssl-checkout.conf` contains a misconfiguration (`SSLEngine off`). Diagnose and repair it to `SSLEngine on`.
