```bash
mkdir -p /etc/apache2/conf-available
cat <<'EOF' > /etc/apache2/conf-available/rewrite-invoice.conf
RewriteEngine On
RewriteCond %{HTTP_HOST} ^invoice\.corp\.internal$
RewriteRule ^/(.*)$ https://invoice.corp.internal/$1 [R=301,L]
EOF
```
