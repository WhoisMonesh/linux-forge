```bash
mkdir -p /opt/devsec/opa
cat <<'EOF' > /opt/devsec/opa/dns.rego
package dns.authz
default allow = false
allow {
  input.role == "dns-admin"
}
EOF
```
