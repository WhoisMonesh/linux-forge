# Fix Apache SSL Disabled Flag (chat)

Production incident on **`chat`**: `/etc/apache2/sites-enabled/fixssl-chat.conf` contains a misconfiguration (`SSLEngine off`). Diagnose and repair it to `SSLEngine on`.
