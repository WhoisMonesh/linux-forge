```bash
grep -n '19999' /etc/nginx/sites-available/edge.conf
sed -i 's|127.0.0.1:19999|127.0.0.1:8080|g' /etc/nginx/sites-available/edge.conf
sed -i 's|old.invalid.local|api.corp.internal|g' /etc/apache2/sites-available/backend.conf
chmod +x /var/www/app/health.sh
ufw allow 443/tcp
nginx -t && apachectl configtest
```

**Root cause & fix:** Three chained defects caused the outage: Nginx proxied to dead port `19999`, Apache served an invalid `ServerName`, the health probe lacked execute permission, and `443/tcp` was blocked by UFW.
