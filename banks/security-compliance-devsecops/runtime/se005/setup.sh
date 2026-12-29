#!/usr/bin/env bash
mkdir -p /opt/devsec/opa
cat <<'EOF' > /opt/devsec/opa/app.rego
# OPA / Gatekeeper Policy (app.rego | se005)
# Environment: production | Owner: security-platform
package default_policy
default allow = false
allow {
  input.role == "app-admin"
}

deny[msg] {
  not allow
  msg := "Access denied by policy se005"
}
EOF
