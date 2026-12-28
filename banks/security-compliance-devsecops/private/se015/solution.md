```bash
mkdir -p /opt/devsec/opa
cat <<'EOF' > /opt/devsec/opa/cache.rego
package cache.authz
default allow = false
allow {
  input.role == "cache-admin"
}
EOF
```
