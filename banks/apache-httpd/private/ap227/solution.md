```bash
mkdir -p /etc/apache2/conf-available
cat <<'EOF' > /etc/apache2/conf-available/rewrite-ledger.conf
RewriteEngine On
RewriteCond %{HTTP_HOST} ^ledger\.corp\.internal$
RewriteRule ^/(.*)$ https://ledger.corp.internal/$1 [R=301,L]
EOF
```
