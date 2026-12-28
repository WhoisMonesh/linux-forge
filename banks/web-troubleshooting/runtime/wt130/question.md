# Fix Nginx Broken Brace/Directive (booking)

Production incident on **`booking`**: `/etc/nginx/conf.d/fixsyn-booking.conf` contains a misconfiguration (`BROKEN_DIRECTIVE foo;`). Diagnose and repair it to `server_tokens off;`.
