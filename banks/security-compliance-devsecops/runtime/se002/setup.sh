#!/usr/bin/env bash
mkdir -p /opt/devsec/opa
cat <<'EOF' > /opt/devsec/opa/adm.rego
# OPA / Gatekeeper Policy (adm.rego | se002)
# Environment: production | Owner: security-platform
package default_policy
default allow = false
allow {
  input.role == "adm-admin"
}

deny[msg] {
  not allow
  msg := "Access denied by policy se002"
}
EOF
