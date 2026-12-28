# Fix Nginx 502 Bad Gateway Upstream (finance)

Production incident on **`finance`**: `/etc/nginx/sites-enabled/fix502-finance.conf` contains a misconfiguration (`19999`). Diagnose and repair it to `proxy_pass http://127.0.0.1:8080;`.
