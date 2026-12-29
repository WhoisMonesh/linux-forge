#!/usr/bin/env bash
mkdir -p /opt/devsec/opa
cat <<'EOF' > /opt/devsec/opa/calc.rego
# OPA / Gatekeeper Policy (calc.rego | se016)
# Environment: production | Owner: security-platform
package default_policy
default allow = false
allow {
  input.role == "calc-admin"
}

deny[msg] {
  not allow
  msg := "Access denied by policy se016"
}
EOF
