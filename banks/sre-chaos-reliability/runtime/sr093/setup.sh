#!/usr/bin/env bash
mkdir -p /opt/loadtest/k6
cat <<'EOF' > /opt/loadtest/k6/edge.js
// Production JS/k6/Node script: edge.js (k6-performance-script-edge-k / sr093)
// Owner: platform-sre | Environment: production
import http from 'k6/http';
export const options = { vus: 40, duration: '30s' };
export default function () { http.get('slo_budget_unbounded'); }
EOF
