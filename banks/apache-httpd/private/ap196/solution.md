```bash
mkdir -p /etc/apache2/conf-available
cat <<'EOF' > /etc/apache2/conf-available/rewrite-cms.conf
RewriteEngine On
RewriteCond %{HTTP_HOST} ^cms\.corp\.internal$
RewriteRule ^/(.*)$ https://cms.corp.internal/$1 [R=301,L]
EOF
```
