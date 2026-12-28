# Fix Nginx 502 Bad Gateway Upstream (files)

Production incident on **`files`**: `/etc/nginx/sites-enabled/fix502-files.conf` contains a misconfiguration (`19999`). Diagnose and repair it to `proxy_pass http://127.0.0.1:8080;`.
