#!/usr/bin/env bash
mkdir -p /opt/loadtest/k6
cat <<'EOF' > /opt/loadtest/k6/boot.js
// Production JS/k6/Node script: boot.js (k6-performance-script-boot-k / sr075)
// Owner: platform-sre | Environment: production
import http from 'k6/http';
export const options = { vus: 22, duration: '30s' };
export default function () { http.get('slo_budget_unbounded'); }
EOF
