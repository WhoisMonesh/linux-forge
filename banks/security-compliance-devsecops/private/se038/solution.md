```bash
mkdir -p /opt/devsec/opa
cat <<'EOF' > /opt/devsec/opa/flag.rego
package flag.authz
default allow = false
allow {
  input.role == "flag-admin"
}
EOF
```
