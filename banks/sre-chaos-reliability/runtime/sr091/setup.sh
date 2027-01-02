#!/usr/bin/env bash
mkdir -p /opt/loadtest/k6
cat <<'EOF' > /opt/loadtest/k6/dns.js
// Production JS/k6/Node script: dns.js (k6-performance-script-dns-k6 / sr091)
// Owner: platform-sre | Environment: production
import http from 'k6/http';
export const options = { vus: 38, duration: '30s' };
export default function () { http.get('slo_budget_unbounded'); }
EOF
