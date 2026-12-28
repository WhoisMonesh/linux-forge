```bash
mkdir -p /etc/apache2/conf-available
cat <<'EOF' > /etc/apache2/conf-available/rewrite-booking.conf
RewriteEngine On
RewriteCond %{HTTP_HOST} ^booking\.corp\.internal$
RewriteRule ^/(.*)$ https://booking.corp.internal/$1 [R=301,L]
EOF
```
