#!/usr/bin/env bash
mkdir -p /opt/loadtest/k6
cat <<'EOF' > /opt/loadtest/k6/cache.js
// Production JS/k6/Node script: cache.js (k6-performance-script-cache- / sr077)
// Owner: platform-sre | Environment: production
import http from 'k6/http';
export const options = { vus: 24, duration: '30s' };
export default function () { http.get('slo_budget_unbounded'); }
EOF
