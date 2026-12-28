```bash
mkdir -p /etc/apache2/conf-available
cat <<'EOF' > /etc/apache2/conf-available/rewrite-fraud.conf
RewriteEngine On
RewriteCond %{HTTP_HOST} ^fraud\.corp\.internal$
RewriteRule ^/(.*)$ https://fraud.corp.internal/$1 [R=301,L]
EOF
```
