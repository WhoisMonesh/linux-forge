#!/usr/bin/env bash
mkdir -p /opt/devsec/opa
cat <<'EOF' > /opt/devsec/opa/cart.rego
# OPA / Gatekeeper Policy (cart.rego | se017)
# Environment: production | Owner: security-platform
package default_policy
default allow = false
allow {
  input.role == "cart-admin"
}

deny[msg] {
  not allow
  msg := "Access denied by policy se017"
}
EOF
