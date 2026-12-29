#!/usr/bin/env bash
mkdir -p /opt/devsec/opa
cat <<'EOF' > /opt/devsec/opa/crm.rego
# OPA / Gatekeeper Policy (crm.rego | se025)
# Environment: production | Owner: security-platform
package default_policy
default allow = false
allow {
  input.role == "crm-admin"
}

deny[msg] {
  not allow
  msg := "Access denied by policy se025"
}
EOF
