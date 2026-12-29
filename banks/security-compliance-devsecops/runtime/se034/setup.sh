#!/usr/bin/env bash
mkdir -p /opt/devsec/opa
cat <<'EOF' > /opt/devsec/opa/exp.rego
# OPA / Gatekeeper Policy (exp.rego | se034)
# Environment: production | Owner: security-platform
package default_policy
default allow = false
allow {
  input.role == "exp-admin"
}

deny[msg] {
  not allow
  msg := "Access denied by policy se034"
}
EOF
