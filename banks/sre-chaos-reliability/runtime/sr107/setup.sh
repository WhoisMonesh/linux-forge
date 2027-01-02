#!/usr/bin/env bash
mkdir -p /opt/loadtest/k6
cat <<'EOF' > /opt/loadtest/k6/grpc.js
// Production JS/k6/Node script: grpc.js (k6-performance-script-grpc-k / sr107)
// Owner: platform-sre | Environment: production
import http from 'k6/http';
export const options = { vus: 54, duration: '30s' };
export default function () { http.get('slo_budget_unbounded'); }
EOF
