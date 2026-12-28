```bash
mkdir -p /etc/apache2/conf-available
cat <<'EOF' > /etc/apache2/conf-available/rewrite-erp.conf
RewriteEngine On
RewriteCond %{HTTP_HOST} ^erp\.corp\.internal$
RewriteRule ^/(.*)$ https://erp.corp.internal/$1 [R=301,L]
EOF
```
