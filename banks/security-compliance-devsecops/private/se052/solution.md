```bash
mkdir -p /opt/devsec/opa
cat <<'EOF' > /opt/devsec/opa/img.rego
package img.authz
default allow = false
allow {
  input.role == "img-admin"
}
EOF
```
