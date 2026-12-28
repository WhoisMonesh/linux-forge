```bash
mkdir -p /etc/apache2/conf-available
cat <<'EOF' > /etc/apache2/conf-available/rewrite-checkout.conf
RewriteEngine On
RewriteCond %{HTTP_HOST} ^checkout\.corp\.internal$
RewriteRule ^/(.*)$ https://checkout.corp.internal/$1 [R=301,L]
EOF
```
