#!/usr/bin/env bash
mkdir -p /opt/devsec/opa
cat <<'EOF' > /opt/devsec/opa/hr.rego
# OPA / Gatekeeper Policy (hr.rego | se049)
# Environment: production | Owner: security-platform
package default_policy
default allow = false
allow {
  input.role == "hr-admin"
}

deny[msg] {
  not allow
  msg := "Access denied by policy se049"
}
EOF
