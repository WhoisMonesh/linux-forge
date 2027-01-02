#!/usr/bin/env bash
mkdir -p /opt/loadtest/k6
cat <<'EOF' > /opt/loadtest/k6/inv.js
// Production JS/k6/Node script: inv.js (k6-performance-script-inv-k6 / sr116)
// Owner: platform-sre | Environment: production
import http from 'k6/http';
export const options = { vus: 63, duration: '30s' };
export default function () { http.get('slo_budget_unbounded'); }
EOF
