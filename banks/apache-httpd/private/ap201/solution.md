```bash
mkdir -p /etc/apache2/conf-available
cat <<'EOF' > /etc/apache2/conf-available/rewrite-docs.conf
RewriteEngine On
RewriteCond %{HTTP_HOST} ^docs\.corp\.internal$
RewriteRule ^/(.*)$ https://docs.corp.internal/$1 [R=301,L]
EOF
```
