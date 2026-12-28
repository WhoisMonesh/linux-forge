```bash
mkdir -p /etc/apache2/conf-available
cat <<'EOF' > /etc/apache2/conf-available/rewrite-flags.conf
RewriteEngine On
RewriteCond %{HTTP_HOST} ^flags\.corp\.internal$
RewriteRule ^/(.*)$ https://flags.corp.internal/$1 [R=301,L]
EOF
```
