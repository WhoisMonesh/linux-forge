#!/usr/bin/env bash
mkdir -p /opt/loadtest/k6
cat <<'EOF' > /opt/loadtest/k6/geo.js
// Production JS/k6/Node script: geo.js (k6-performance-script-geo-k6 / sr104)
// Owner: platform-sre | Environment: production
import http from 'k6/http';
export const options = { vus: 51, duration: '30s' };
export default function () { http.get('slo_budget_unbounded'); }
EOF
