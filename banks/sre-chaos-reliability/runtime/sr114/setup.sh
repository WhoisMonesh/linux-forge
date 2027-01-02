#!/usr/bin/env bash
mkdir -p /opt/loadtest/k6
cat <<'EOF' > /opt/loadtest/k6/img.js
// Production JS/k6/Node script: img.js (k6-performance-script-img-k6 / sr114)
// Owner: platform-sre | Environment: production
import http from 'k6/http';
export const options = { vus: 61, duration: '30s' };
export default function () { http.get('slo_budget_unbounded'); }
EOF
