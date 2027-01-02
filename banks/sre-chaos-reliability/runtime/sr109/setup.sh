#!/usr/bin/env bash
mkdir -p /opt/loadtest/k6
cat <<'EOF' > /opt/loadtest/k6/ha.js
// Production JS/k6/Node script: ha.js (k6-performance-script-ha-k6 / sr109)
// Owner: platform-sre | Environment: production
import http from 'k6/http';
export const options = { vus: 56, duration: '30s' };
export default function () { http.get('slo_budget_unbounded'); }
EOF
