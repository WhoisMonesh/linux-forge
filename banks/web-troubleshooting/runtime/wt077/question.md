# Fix Nginx 504 Gateway Timeout (grpc)

Production incident on **`grpc`**: `/etc/nginx/conf.d/fix504-grpc.conf` contains a misconfiguration (`proxy_read_timeout 1s;`). Diagnose and repair it to `proxy_read_timeout 60s;`.
