**Where to look:** Check `/etc/nginx/conf.d/tls-edge.conf`, `/opt/tls/privkey.pem`, and `/etc/cron.d/cert-renew`.

---

**How to inspect:** Run `grep -n ssl_certificate /etc/nginx/conf.d/tls-edge.conf`, `stat /opt/tls/privkey.pem`, and `cat /etc/cron.d/cert-renew`.

---

**Fix strategy:** Point `ssl_certificate` to `/etc/letsencrypt/live/corp/fullchain.pem`, run `chmod 0600 /opt/tls/privkey.pem`, and enable `certbot renew --quiet`.
