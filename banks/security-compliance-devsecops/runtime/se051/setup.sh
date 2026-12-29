#!/usr/bin/env bash
mkdir -p /opt/devsec/opa
cat <<'EOF' > /opt/devsec/opa/idx.rego
# OPA / Gatekeeper Policy (idx.rego | se051)
# Environment: production | Owner: security-platform
package default_policy
default allow = false
allow {
  input.role == "idx-admin"
}

deny[msg] {
  not allow
  msg := "Access denied by policy se051"
}
EOF
