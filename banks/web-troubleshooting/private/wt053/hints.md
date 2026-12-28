Inspect `/etc/nginx/conf.d/fix504-cdn.conf` with `cat /etc/nginx/conf.d/fix504-cdn.conf`.

---

Replace `proxy_read_timeout 1s;` with `proxy_read_timeout 60s;`.
