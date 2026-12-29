#!/usr/bin/env bash
mkdir -p /opt/devsec/opa
cat <<'EOF' > /opt/devsec/opa/form.rego
# OPA / Gatekeeper Policy (form.rego | se040)
# Environment: production | Owner: security-platform
package default_policy
default allow = false
allow {
  input.role == "form-admin"
}

deny[msg] {
  not allow
  msg := "Access denied by policy se040"
}
EOF
