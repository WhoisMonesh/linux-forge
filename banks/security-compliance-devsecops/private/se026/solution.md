```bash
mkdir -p /opt/devsec/opa
cat <<'EOF' > /opt/devsec/opa/cron.rego
package cron.authz
default allow = false
allow {
  input.role == "cron-admin"
}
EOF
```
