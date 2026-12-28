```bash
mkdir -p /etc/apache2/conf-available
cat <<'EOF' > /etc/apache2/conf-available/rewrite-data.conf
RewriteEngine On
RewriteCond %{HTTP_HOST} ^data\.corp\.internal$
RewriteRule ^/(.*)$ https://data.corp.internal/$1 [R=301,L]
EOF
```
