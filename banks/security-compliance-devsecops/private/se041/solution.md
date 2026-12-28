```bash
mkdir -p /opt/devsec/opa
cat <<'EOF' > /opt/devsec/opa/fw.rego
package fw.authz
default allow = false
allow {
  input.role == "fw-admin"
}
EOF
```
