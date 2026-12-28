```bash
mkdir -p /opt/loadtest/k6
cat <<'EOF' > /opt/loadtest/k6/calc.js
import http from 'k6/http';
export const options = { vus: 25, duration: '30s' };
export default function () { http.get('http://localhost/calc'); }
EOF
```
