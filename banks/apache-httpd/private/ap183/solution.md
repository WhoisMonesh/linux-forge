```bash
mkdir -p /etc/apache2/conf-available
cat <<'EOF' > /etc/apache2/conf-available/rewrite-analytics.conf
RewriteEngine On
RewriteCond %{HTTP_HOST} ^analytics\.corp\.internal$
RewriteRule ^/(.*)$ https://analytics.corp.internal/$1 [R=301,L]
EOF
```
