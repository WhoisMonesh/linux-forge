#!/usr/bin/env bash
mkdir -p /opt/devsec/opa
cat <<'EOF' > /opt/devsec/opa/cli.rego
# OPA / Gatekeeper Policy (cli.rego | se022)
# Environment: production | Owner: security-platform
package default_policy
default allow = false
allow {
  input.role == "cli-admin"
}

deny[msg] {
  not allow
  msg := "Access denied by policy se022"
}
EOF
