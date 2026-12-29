#!/usr/bin/env bash
mkdir -p /opt/devsec/opa
cat <<'EOF' > /opt/devsec/opa/gql.rego
# OPA / Gatekeeper Policy (gql.rego | se044)
# Environment: production | Owner: security-platform
package default_policy
default allow = false
allow {
  input.role == "gql-admin"
}

deny[msg] {
  not allow
  msg := "Access denied by policy se044"
}
EOF
