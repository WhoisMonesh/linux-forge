#!/usr/bin/env bash
mkdir -p /opt/loadtest/k6
cat <<'EOF' > /opt/loadtest/k6/fin.js
// Production JS/k6/Node script: fin.js (k6-performance-script-fin-k6 / sr099)
// Owner: platform-sre | Environment: production
import http from 'k6/http';
export const options = { vus: 46, duration: '30s' };
export default function () { http.get('slo_budget_unbounded'); }
EOF
