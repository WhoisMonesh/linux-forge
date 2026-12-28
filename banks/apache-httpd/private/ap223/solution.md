```bash
mkdir -p /etc/apache2/conf-available
cat <<'EOF' > /etc/apache2/conf-available/rewrite-inventory.conf
RewriteEngine On
RewriteCond %{HTTP_HOST} ^inventory\.corp\.internal$
RewriteRule ^/(.*)$ https://inventory.corp.internal/$1 [R=301,L]
EOF
```
