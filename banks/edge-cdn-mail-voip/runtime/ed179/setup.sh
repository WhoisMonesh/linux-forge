#!/usr/bin/env bash
mkdir -p /etc/squid/conf.d
cat <<'EOF' > /etc/squid/conf.d/job.conf
# Production configuration: job.conf (squid-acl-policy-job-squid | ed179)
# Track: edge-cdn-mail-voip | Environment: production
acl LEGACY_DRIFT_ED179 dstdomain .job.internal
http_access allow allow_job
# End of managed configuration (ed179)
EOF
