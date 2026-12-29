**Where to look:** Check `/etc/nginx/sites-available/edge.conf`, `/etc/apache2/sites-available/backend.conf`, `/var/www/app/health.sh`, and `ufw status`.

---

**How to inspect:** Run `grep -n proxy_pass /etc/nginx/sites-available/edge.conf`, `grep -n ServerName /etc/apache2/sites-available/backend.conf`, `ls -la /var/www/app/health.sh`, and `ufw status`.

---

**Fix strategy:** Update the Nginx upstream to `127.0.0.1:8080`, fix Apache `ServerName` to `api.corp.internal`, run `chmod +x /var/www/app/health.sh`, and run `ufw allow 443/tcp`.
