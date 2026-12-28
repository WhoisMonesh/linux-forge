```bash
mkdir -p /opt/devsec/opa
cat <<'EOF' > /opt/devsec/opa/cdn.rego
package cdn.authz
default allow = false
allow {
  input.role == "cdn-admin"
}
EOF
```
