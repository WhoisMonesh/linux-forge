Inspect `/etc/nginx/sites-enabled/fix502-downloads.conf` to find `19999`.

---

Replace it with `proxy_pass http://127.0.0.1:8080;`.
