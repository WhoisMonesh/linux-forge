```bash
mkdir -p /etc/apache2/conf-available
cat <<'EOF' > /etc/apache2/conf-available/rewrite-downloads.conf
RewriteEngine On
RewriteCond %{HTTP_HOST} ^downloads\.corp\.internal$
RewriteRule ^/(.*)$ https://downloads.corp.internal/$1 [R=301,L]
EOF
```
