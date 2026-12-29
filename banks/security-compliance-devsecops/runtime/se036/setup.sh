#!/usr/bin/env bash
mkdir -p /opt/devsec/opa
cat <<'EOF' > /opt/devsec/opa/file.rego
# OPA / Gatekeeper Policy (file.rego | se036)
# Environment: production | Owner: security-platform
package default_policy
default allow = false
allow {
  input.role == "file-admin"
}

deny[msg] {
  not allow
  msg := "Access denied by policy se036"
}
EOF
