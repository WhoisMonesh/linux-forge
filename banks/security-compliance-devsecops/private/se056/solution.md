```bash
mkdir -p /opt/devsec/opa
cat <<'EOF' > /opt/devsec/opa/key.rego
package key.authz
default allow = false
allow {
  input.role == "key-admin"
}
EOF
```
