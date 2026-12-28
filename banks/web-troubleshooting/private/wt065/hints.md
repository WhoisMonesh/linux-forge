Inspect `/etc/nginx/conf.d/fix504-events.conf` with `cat /etc/nginx/conf.d/fix504-events.conf`.

---

Replace `proxy_read_timeout 1s;` with `proxy_read_timeout 60s;`.
