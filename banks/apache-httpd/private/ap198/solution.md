```bash
mkdir -p /etc/apache2/conf-available
cat <<'EOF' > /etc/apache2/conf-available/rewrite-crm.conf
RewriteEngine On
RewriteCond %{HTTP_HOST} ^crm\.corp\.internal$
RewriteRule ^/(.*)$ https://crm.corp.internal/$1 [R=301,L]
EOF
```
