#!/usr/bin/env bash
mkdir -p /opt/loadtest/k6
cat <<'EOF' > /opt/loadtest/k6/arch.js
// Production JS/k6/Node script: arch.js (k6-performance-script-arch-k / sr068)
// Owner: platform-sre | Environment: production
import http from 'k6/http';
export const options = { vus: 15, duration: '30s' };
export default function () { http.get('slo_budget_unbounded'); }
EOF
