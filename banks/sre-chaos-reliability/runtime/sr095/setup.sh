#!/usr/bin/env bash
mkdir -p /opt/loadtest/k6
cat <<'EOF' > /opt/loadtest/k6/evt.js
// Production JS/k6/Node script: evt.js (k6-performance-script-evt-k6 / sr095)
// Owner: platform-sre | Environment: production
import http from 'k6/http';
export const options = { vus: 42, duration: '30s' };
export default function () { http.get('slo_budget_unbounded'); }
EOF
