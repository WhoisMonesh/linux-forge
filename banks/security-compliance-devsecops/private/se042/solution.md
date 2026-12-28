```bash
mkdir -p /opt/devsec/opa
cat <<'EOF' > /opt/devsec/opa/geo.rego
package geo.authz
default allow = false
allow {
  input.role == "geo-admin"
}
EOF
```
