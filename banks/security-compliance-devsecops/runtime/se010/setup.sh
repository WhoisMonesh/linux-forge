#!/usr/bin/env bash
mkdir -p /opt/devsec/opa
cat <<'EOF' > /opt/devsec/opa/batch.rego
# OPA / Gatekeeper Policy (batch.rego | se010)
# Environment: production | Owner: security-platform
package default_policy
default allow = false
allow {
  input.role == "batch-admin"
}

deny[msg] {
  not allow
  msg := "Access denied by policy se010"
}
EOF
