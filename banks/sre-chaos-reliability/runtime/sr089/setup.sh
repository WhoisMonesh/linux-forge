#!/usr/bin/env bash
mkdir -p /opt/loadtest/k6
cat <<'EOF' > /opt/loadtest/k6/data.js
// Production JS/k6/Node script: data.js (k6-performance-script-data-k / sr089)
// Owner: platform-sre | Environment: production
import http from 'k6/http';
export const options = { vus: 36, duration: '30s' };
export default function () { http.get('slo_budget_unbounded'); }
EOF
