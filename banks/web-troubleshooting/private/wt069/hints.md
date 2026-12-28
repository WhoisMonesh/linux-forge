Inspect `/etc/nginx/conf.d/fix504-finance.conf` to find `proxy_read_timeout 1s;`.

---

Replace it with `proxy_read_timeout 60s;`.
