```bash
mkdir -p /etc/apache2/conf-available
cat <<'EOF' > /etc/apache2/conf-available/sec-geo.conf
<Directory /var/www/geo>
    Options -Indexes -FollowSymLinks
    Header always set X-Content-Type-Options nosniff
    Header always set X-Frame-Options DENY
</Directory>
EOF
```
