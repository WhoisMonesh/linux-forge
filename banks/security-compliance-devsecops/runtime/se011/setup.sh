#!/usr/bin/env bash
mkdir -p /opt/devsec/opa
cat <<'EOF' > /opt/devsec/opa/bill.rego
# OPA / Gatekeeper Policy (bill.rego | se011)
# Environment: production | Owner: security-platform
package default_policy
default allow = false
allow {
  input.role == "bill-admin"
}

deny[msg] {
  not allow
  msg := "Access denied by policy se011"
}
EOF
