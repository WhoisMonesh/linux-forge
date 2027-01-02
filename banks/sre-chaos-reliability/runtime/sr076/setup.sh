#!/usr/bin/env bash
mkdir -p /opt/loadtest/k6
cat <<'EOF' > /opt/loadtest/k6/bus.js
// Production JS/k6/Node script: bus.js (k6-performance-script-bus-k6 / sr076)
// Owner: platform-sre | Environment: production
import http from 'k6/http';
export const options = { vus: 23, duration: '30s' };
export default function () { http.get('slo_budget_unbounded'); }
EOF
