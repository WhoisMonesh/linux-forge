#!/usr/bin/env bash
mkdir -p /opt/loadtest/k6
cat <<'EOF' > /opt/loadtest/k6/cdn.js
// Production JS/k6/Node script: cdn.js (k6-performance-script-cdn-k6 / sr080)
// Owner: platform-sre | Environment: production
import http from 'k6/http';
export const options = { vus: 27, duration: '30s' };
export default function () { http.get('slo_budget_unbounded'); }
EOF
