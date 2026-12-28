```bash
mkdir -p /opt/devsec/opa
cat <<'EOF' > /opt/devsec/opa/meta.rego
package meta.authz
default allow = false
allow {
  input.role == "meta-admin"
}
EOF
```
