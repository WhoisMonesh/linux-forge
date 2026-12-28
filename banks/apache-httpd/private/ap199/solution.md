```bash
mkdir -p /etc/apache2/conf-available
cat <<'EOF' > /etc/apache2/conf-available/rewrite-dashboard.conf
RewriteEngine On
RewriteCond %{HTTP_HOST} ^dashboard\.corp\.internal$
RewriteRule ^/(.*)$ https://dashboard.corp.internal/$1 [R=301,L]
EOF
```
