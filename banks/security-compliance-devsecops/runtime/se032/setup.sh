#!/usr/bin/env bash
mkdir -p /opt/devsec/opa
cat <<'EOF' > /opt/devsec/opa/etl.rego
# OPA / Gatekeeper Policy (etl.rego | se032)
# Environment: production | Owner: security-platform
package default_policy
default allow = false
allow {
  input.role == "etl-admin"
}

deny[msg] {
  not allow
  msg := "Access denied by policy se032"
}
EOF
