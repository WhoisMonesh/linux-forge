```bash
mkdir -p /opt/loadtest/k6
cat <<'EOF' > /opt/loadtest/k6/docs.js
import http from 'k6/http';
export const options = { vus: 39, duration: '30s' };
export default function () { http.get('http://localhost/docs'); }
EOF
```
