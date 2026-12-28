```bash
mkdir -p /etc/apache2/conf-available
cat <<'EOF' > /etc/apache2/conf-available/rewrite-mobile.conf
RewriteEngine On
RewriteCond %{HTTP_HOST} ^mobile\.corp\.internal$
RewriteRule ^/(.*)$ https://mobile.corp.internal/$1 [R=301,L]
EOF
```
