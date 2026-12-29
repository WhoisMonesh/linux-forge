```bash
sed -i 's|/etc/ssl/expired/old.pem|/etc/letsencrypt/live/corp/fullchain.pem|g' /etc/nginx/conf.d/tls-edge.conf
chmod 0600 /opt/tls/privkey.pem
sed -i 's|echo "renew disabled"|certbot renew --quiet|g' /etc/cron.d/cert-renew
cat /etc/nginx/conf.d/tls-edge.conf /etc/cron.d/cert-renew
```

**Root cause & fix:** Nginx referenced an expired certificate path, private key permissions were world-readable (`0644`), and the renewal cron job was stubbed out.
