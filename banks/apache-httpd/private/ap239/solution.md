```bash
mkdir -p /etc/apache2/conf-available
cat <<'EOF' > /etc/apache2/conf-available/rewrite-orders.conf
RewriteEngine On
RewriteCond %{HTTP_HOST} ^orders\.corp\.internal$
RewriteRule ^/(.*)$ https://orders.corp.internal/$1 [R=301,L]
EOF
```
