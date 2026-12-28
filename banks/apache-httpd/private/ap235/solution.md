```bash
mkdir -p /etc/apache2/conf-available
cat <<'EOF' > /etc/apache2/conf-available/rewrite-metrics.conf
RewriteEngine On
RewriteCond %{HTTP_HOST} ^metrics\.corp\.internal$
RewriteRule ^/(.*)$ https://metrics.corp.internal/$1 [R=301,L]
EOF
```
