# Fix Apache SSL Disabled Flag (grpc)

Production incident on **`grpc`**: `/etc/apache2/sites-enabled/fixssl-grpc.conf` contains a misconfiguration (`SSLEngine off`). Diagnose and repair it to `SSLEngine on`.
