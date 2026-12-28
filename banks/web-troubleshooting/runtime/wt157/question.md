# Fix Nginx Broken Brace/Directive (grpc)

Production incident on **`grpc`**: `/etc/nginx/conf.d/fixsyn-grpc.conf` contains a misconfiguration (`BROKEN_DIRECTIVE foo;`). Diagnose and repair it to `server_tokens off;`.
