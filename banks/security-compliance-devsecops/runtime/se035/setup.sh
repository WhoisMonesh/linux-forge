#!/usr/bin/env bash
mkdir -p /opt/devsec/opa
cat <<'EOF' > /opt/devsec/opa/fed.rego
# OPA / Gatekeeper Policy (fed.rego | se035)
# Environment: production | Owner: security-platform
package default_policy
default allow = false
allow {
  input.role == "fed-admin"
}

deny[msg] {
  not allow
  msg := "Access denied by policy se035"
}
EOF
