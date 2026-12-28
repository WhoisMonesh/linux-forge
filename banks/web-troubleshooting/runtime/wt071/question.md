# Fix Nginx 504 Gateway Timeout (forms)

Production incident on **`forms`**: `/etc/nginx/conf.d/fix504-forms.conf` contains a misconfiguration (`proxy_read_timeout 1s;`). Diagnose and repair it to `proxy_read_timeout 60s;`.
