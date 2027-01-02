#!/usr/bin/env bash
mkdir -p /opt/loadtest/k6
cat <<'EOF' > /opt/loadtest/k6/auth.js
// Production JS/k6/Node script: auth.js (k6-performance-script-auth-k / sr069)
// Owner: platform-sre | Environment: production
import http from 'k6/http';
export const options = { vus: 16, duration: '30s' };
export default function () { http.get('slo_budget_unbounded'); }
EOF
