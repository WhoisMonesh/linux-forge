#!/usr/bin/env bash
mkdir -p /opt/loadtest/k6
cat <<'EOF' > /opt/loadtest/k6/bill.js
// Production JS/k6/Node script: bill.js (k6-performance-script-bill-k / sr073)
// Owner: platform-sre | Environment: production
import http from 'k6/http';
export const options = { vus: 20, duration: '30s' };
export default function () { http.get('slo_budget_unbounded'); }
EOF
