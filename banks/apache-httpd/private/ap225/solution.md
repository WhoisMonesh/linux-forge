```bash
mkdir -p /etc/apache2/conf-available
cat <<'EOF' > /etc/apache2/conf-available/rewrite-jobs.conf
RewriteEngine On
RewriteCond %{HTTP_HOST} ^jobs\.corp\.internal$
RewriteRule ^/(.*)$ https://jobs.corp.internal/$1 [R=301,L]
EOF
```
