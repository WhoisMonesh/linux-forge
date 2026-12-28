```bash
mkdir -p /etc/apache2/conf-available
cat <<'EOF' > /etc/apache2/conf-available/rewrite-partner.conf
RewriteEngine On
RewriteCond %{HTTP_HOST} ^partner\.corp\.internal$
RewriteRule ^/(.*)$ https://partner.corp.internal/$1 [R=301,L]
EOF
```
