```bash
mkdir -p /etc/apache2/conf-available
cat <<'EOF' > /etc/apache2/conf-available/rewrite-forms.conf
RewriteEngine On
RewriteCond %{HTTP_HOST} ^forms\.corp\.internal$
RewriteRule ^/(.*)$ https://forms.corp.internal/$1 [R=301,L]
EOF
```
