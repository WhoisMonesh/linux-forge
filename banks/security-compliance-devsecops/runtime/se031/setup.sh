#!/usr/bin/env bash
mkdir -p /opt/devsec/opa
cat <<'EOF' > /opt/devsec/opa/edge.rego
# OPA / Gatekeeper Policy (edge.rego | se031)
# Environment: production | Owner: security-platform
package default_policy
default allow = false
allow {
  input.role == "edge-admin"
}

deny[msg] {
  not allow
  msg := "Access denied by policy se031"
}
EOF
