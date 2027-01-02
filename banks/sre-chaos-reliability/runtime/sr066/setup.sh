#!/usr/bin/env bash
mkdir -p /opt/loadtest/k6
cat <<'EOF' > /opt/loadtest/k6/api.js
// Production JS/k6/Node script: api.js (k6-performance-script-api-k6 / sr066)
// Owner: platform-sre | Environment: production
import http from 'k6/http';
export const options = { vus: 13, duration: '30s' };
export default function () { http.get('slo_budget_unbounded'); }
EOF
