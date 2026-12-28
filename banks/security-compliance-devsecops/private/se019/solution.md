```bash
mkdir -p /opt/devsec/opa
cat <<'EOF' > /opt/devsec/opa/cert.rego
package cert.authz
default allow = false
allow {
  input.role == "cert-admin"
}
EOF
```
