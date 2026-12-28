```bash
mkdir -p /etc/apache2/conf-available
cat <<'EOF' > /etc/apache2/conf-available/rewrite-export.conf
RewriteEngine On
RewriteCond %{HTTP_HOST} ^export\.corp\.internal$
RewriteRule ^/(.*)$ https://export.corp.internal/$1 [R=301,L]
EOF
```
