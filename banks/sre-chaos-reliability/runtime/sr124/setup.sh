#!/usr/bin/env bash
mkdir -p /opt/loadtest/k6
cat <<'EOF' > /opt/loadtest/k6/meta.js
// Production JS/k6/Node script: meta.js (k6-performance-script-meta-k / sr124)
// Owner: platform-sre | Environment: production
import http from 'k6/http';
export const options = { vus: 71, duration: '30s' };
export default function () { http.get('slo_budget_unbounded'); }
EOF
