Inspect `/etc/nginx/conf.d/fix504-grpc.conf` with `cat /etc/nginx/conf.d/fix504-grpc.conf`.

---

Replace `proxy_read_timeout 1s;` with `proxy_read_timeout 60s;`.
