# Fix Apache SSL Disabled Flag (booking)

Production incident on **`booking`**: `/etc/apache2/sites-enabled/fixssl-booking.conf` contains a misconfiguration (`SSLEngine off`). Diagnose and repair it to `SSLEngine on`.
