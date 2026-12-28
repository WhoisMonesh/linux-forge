```bash
mkdir -p /opt/devsec/opa
cat <<'EOF' > /opt/devsec/opa/boot.rego
package boot.authz
default allow = false
allow {
  input.role == "boot-admin"
}
EOF
```
