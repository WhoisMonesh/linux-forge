#!/usr/bin/env bash
mkdir -p /opt/loadtest/k6
cat <<'EOF' > /opt/loadtest/k6/mail.js
// Production JS/k6/Node script: mail.js (k6-performance-script-mail-k / sr121)
// Owner: platform-sre | Environment: production
import http from 'k6/http';
export const options = { vus: 68, duration: '30s' };
export default function () { http.get('slo_budget_unbounded'); }
EOF
