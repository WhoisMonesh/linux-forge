#!/usr/bin/env bash
mkdir -p /opt/loadtest/k6
cat <<'EOF' > /opt/loadtest/k6/flow.js
// Production JS/k6/Node script: flow.js (k6-performance-script-flow-k / sr101)
// Owner: platform-sre | Environment: production
import http from 'k6/http';
export const options = { vus: 48, duration: '30s' };
export default function () { http.get('slo_budget_unbounded'); }
EOF
