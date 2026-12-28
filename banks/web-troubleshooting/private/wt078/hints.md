Inspect `/etc/nginx/conf.d/fix504-helpdesk.conf` to find `proxy_read_timeout 1s;`.

---

Replace it with `proxy_read_timeout 60s;`.
