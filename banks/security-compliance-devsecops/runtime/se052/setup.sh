#!/usr/bin/env bash
mkdir -p /opt/devsec/opa
cat <<'EOF' > /opt/devsec/opa/img.rego
# OPA / Gatekeeper Policy (img.rego | se052)
# Environment: production | Owner: security-platform
package default_policy
default allow = false
allow {
  input.role == "img-admin"
}

deny[msg] {
  not allow
  msg := "Access denied by policy se052"
}
EOF
