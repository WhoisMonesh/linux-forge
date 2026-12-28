```bash
mkdir -p /opt/devsec/opa
cat <<'EOF' > /opt/devsec/opa/log.rego
package log.authz
default allow = false
allow {
  input.role == "log-admin"
}
EOF
```
