#!/usr/bin/env bash
mkdir -p /opt/loadtest/k6
cat <<'EOF' > /opt/loadtest/k6/cart.js
// Production JS/k6/Node script: cart.js (k6-performance-script-cart-k / sr079)
// Owner: platform-sre | Environment: production
import http from 'k6/http';
export const options = { vus: 26, duration: '30s' };
export default function () { http.get('slo_budget_unbounded'); }
EOF
