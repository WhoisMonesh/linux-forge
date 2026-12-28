```bash
mkdir -p /opt/devsec/opa
cat <<'EOF' > /opt/devsec/opa/arch.rego
package arch.authz
default allow = false
allow {
  input.role == "arch-admin"
}
EOF
```
