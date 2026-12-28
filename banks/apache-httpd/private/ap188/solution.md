```bash
mkdir -p /etc/apache2/conf-available
cat <<'EOF' > /etc/apache2/conf-available/rewrite-billing.conf
RewriteEngine On
RewriteCond %{HTTP_HOST} ^billing\.corp\.internal$
RewriteRule ^/(.*)$ https://billing.corp.internal/$1 [R=301,L]
EOF
```
