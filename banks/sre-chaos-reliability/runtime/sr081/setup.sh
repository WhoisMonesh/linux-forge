#!/usr/bin/env bash
mkdir -p /opt/loadtest/k6
cat <<'EOF' > /opt/loadtest/k6/cert.js
// Production JS/k6/Node script: cert.js (k6-performance-script-cert-k / sr081)
// Owner: platform-sre | Environment: production
import http from 'k6/http';
export const options = { vus: 28, duration: '30s' };
export default function () { http.get('slo_budget_unbounded'); }
EOF
