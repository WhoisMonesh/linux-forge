#!/usr/bin/env bash
mkdir -p /opt/devsec/opa
cat <<'EOF' > /opt/devsec/opa/cms.rego
# OPA / Gatekeeper Policy (cms.rego | se023)
# Environment: production | Owner: security-platform
package default_policy
default allow = false
allow {
  input.role == "cms-admin"
}

deny[msg] {
  not allow
  msg := "Access denied by policy se023"
}
EOF
