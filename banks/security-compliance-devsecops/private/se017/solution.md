```bash
mkdir -p /opt/devsec/opa
cat <<'EOF' > /opt/devsec/opa/cart.rego
package cart.authz
default allow = false
allow {
  input.role == "cart-admin"
}
EOF
```
