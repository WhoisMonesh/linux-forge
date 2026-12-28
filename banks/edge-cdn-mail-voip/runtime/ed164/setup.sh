#!/usr/bin/env bash
mkdir -p /etc/squid/conf.d
cat <<'EOF' > /etc/squid/conf.d/form.conf
# Production configuration: form.conf (squid-acl-policy-form-squid | ed164)
# Track: edge-cdn-mail-voip | Environment: production
acl LEGACY_DRIFT_ED164 dstdomain .form.internal
http_access allow allow_form
# End of managed configuration (ed164)
EOF
