# Fix Apache SSL Disabled Flag (helpdesk)

Production incident on **`helpdesk`**: `/etc/apache2/sites-enabled/fixssl-helpdesk.conf` contains a misconfiguration (`SSLEngine off`). Diagnose and repair it to `SSLEngine on`.
