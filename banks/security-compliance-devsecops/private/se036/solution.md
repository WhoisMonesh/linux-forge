```bash
mkdir -p /opt/devsec/opa
cat <<'EOF' > /opt/devsec/opa/file.rego
package file.authz
default allow = false
allow {
  input.role == "file-admin"
}
EOF
```
