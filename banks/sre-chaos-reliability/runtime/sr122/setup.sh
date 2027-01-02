#!/usr/bin/env bash
mkdir -p /opt/loadtest/k6
cat <<'EOF' > /opt/loadtest/k6/map.js
// Production JS/k6/Node script: map.js (k6-performance-script-map-k6 / sr122)
// Owner: platform-sre | Environment: production
import http from 'k6/http';
export const options = { vus: 69, duration: '30s' };
export default function () { http.get('slo_budget_unbounded'); }
EOF
