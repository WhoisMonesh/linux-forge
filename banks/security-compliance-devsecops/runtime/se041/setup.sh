#!/usr/bin/env bash
mkdir -p /opt/devsec/opa
cat <<'EOF' > /opt/devsec/opa/fw.rego
# OPA / Gatekeeper Policy (fw.rego | se041)
# Environment: production | Owner: security-platform
package default_policy
default allow = false
allow {
  input.role == "fw-admin"
}

deny[msg] {
  not allow
  msg := "Access denied by policy se041"
}
EOF
