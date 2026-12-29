#!/usr/bin/env bash
mkdir -p /opt/devsec/opa
cat <<'EOF' > /opt/devsec/opa/data.rego
# OPA / Gatekeeper Policy (data.rego | se027)
# Environment: production | Owner: security-platform
package default_policy
default allow = false
allow {
  input.role == "data-admin"
}

deny[msg] {
  not allow
  msg := "Access denied by policy se027"
}
EOF
