```bash
mkdir -p /opt/loadtest/k6
cat <<'EOF' > /opt/loadtest/k6/cert.js
import http from 'k6/http';
export const options = { vus: 28, duration: '30s' };
export default function () { http.get('http://localhost/cert'); }
EOF
```
