#!/usr/bin/env bash
mkdir -p /opt/devsec/opa
cat <<'EOF' > /opt/devsec/opa/iam.rego
# OPA / Gatekeeper Policy (iam.rego | se050)
# Environment: production | Owner: security-platform
package default_policy
default allow = false
allow {
  input.role == "iam-admin"
}

deny[msg] {
  not allow
  msg := "Access denied by policy se050"
}
EOF
