#!/usr/bin/env bash
mkdir -p /opt/devsec/opa
cat <<'EOF' > /opt/devsec/opa/flow.rego
# OPA / Gatekeeper Policy (flow.rego | se039)
# Environment: production | Owner: security-platform
package default_policy
default allow = false
allow {
  input.role == "flow-admin"
}

deny[msg] {
  not allow
  msg := "Access denied by policy se039"
}
EOF
