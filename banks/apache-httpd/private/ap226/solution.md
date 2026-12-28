```bash
mkdir -p /etc/apache2/conf-available
cat <<'EOF' > /etc/apache2/conf-available/rewrite-kiosk.conf
RewriteEngine On
RewriteCond %{HTTP_HOST} ^kiosk\.corp\.internal$
RewriteRule ^/(.*)$ https://kiosk.corp.internal/$1 [R=301,L]
EOF
```
