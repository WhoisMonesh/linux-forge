#!/usr/bin/env bash
mkdir -p /opt/devsec/opa
cat <<'EOF' > /opt/devsec/opa/acct.rego
# Seeded-Node: {{.node}} | Env: {{.env}} | Owner: {{.owner}} | Ticket: INC-{{.ticket}} | IP: 10.42.{{.octet}}.10
# OPA / Gatekeeper Policy (acct.rego | se001)
# Environment: production | Owner: security-platform
package default_policy
default allow = false
allow {
  input.role == "acct-admin"
}

deny[msg] {
  not allow
  msg := "Access denied by policy se001"
}
EOF
