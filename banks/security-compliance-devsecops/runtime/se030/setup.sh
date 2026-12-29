#!/usr/bin/env bash
mkdir -p /opt/devsec/opa
cat <<'EOF' > /opt/devsec/opa/docs.rego
# OPA / Gatekeeper Policy (docs.rego | se030)
# Environment: production | Owner: security-platform
package default_policy
default allow = false
allow {
  input.role == "docs-admin"
}

deny[msg] {
  not allow
  msg := "Access denied by policy se030"
}
EOF
