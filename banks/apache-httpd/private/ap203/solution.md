```bash
mkdir -p /etc/apache2/conf-available
cat <<'EOF' > /etc/apache2/conf-available/rewrite-email.conf
RewriteEngine On
RewriteCond %{HTTP_HOST} ^email\.corp\.internal$
RewriteRule ^/(.*)$ https://email.corp.internal/$1 [R=301,L]
EOF
```
