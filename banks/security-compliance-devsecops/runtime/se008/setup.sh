#!/usr/bin/env bash
mkdir -p /opt/devsec/opa
cat <<'EOF' > /opt/devsec/opa/auto.rego
# OPA / Gatekeeper Policy (auto.rego | se008)
# Environment: production | Owner: security-platform
package default_policy
default allow = false
allow {
  input.role == "auto-admin"
}

deny[msg] {
  not allow
  msg := "Access denied by policy se008"
}
EOF
