# Fix Nginx 504 Gateway Timeout (booking)

Production incident on **`booking`**: `/etc/nginx/conf.d/fix504-booking.conf` contains a misconfiguration (`proxy_read_timeout 1s;`). Diagnose and repair it to `proxy_read_timeout 60s;`.
