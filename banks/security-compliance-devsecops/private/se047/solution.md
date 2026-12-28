```bash
mkdir -p /opt/devsec/opa
cat <<'EOF' > /opt/devsec/opa/ha.rego
package ha.authz
default allow = false
allow {
  input.role == "ha-admin"
}
EOF
```
