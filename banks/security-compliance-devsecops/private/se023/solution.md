```bash
mkdir -p /opt/devsec/opa
cat <<'EOF' > /opt/devsec/opa/cms.rego
package cms.authz
default allow = false
allow {
  input.role == "cms-admin"
}
EOF
```
