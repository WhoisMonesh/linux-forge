#!/usr/bin/env bash
mkdir -p /opt/devsec/opa
cat <<'EOF' > /opt/devsec/opa/ci.rego
# OPA / Gatekeeper Policy (ci.rego | se021)
# Environment: production | Owner: security-platform
package default_policy
default allow = false
allow {
  input.role == "ci-admin"
}

deny[msg] {
  not allow
  msg := "Access denied by policy se021"
}
EOF
