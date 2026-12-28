Inspect `/etc/nginx/conf.d/fixtls-identity.conf` to find `TLSv1 TLSv1.1;`.

---

Replace it with `ssl_protocols TLSv1.2 TLSv1.3;`.
