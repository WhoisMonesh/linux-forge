```bash
mkdir -p /opt/devsec/opa
cat <<'EOF' > /opt/devsec/opa/blob.rego
package blob.authz
default allow = false
allow {
  input.role == "blob-admin"
}
EOF
```
