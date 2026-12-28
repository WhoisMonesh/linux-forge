# Fix Apache SSL Disabled Flag (events)

Production incident on **`events`**: `/etc/apache2/sites-enabled/fixssl-events.conf` contains a misconfiguration (`SSLEngine off`). Diagnose and repair it to `SSLEngine on`.
