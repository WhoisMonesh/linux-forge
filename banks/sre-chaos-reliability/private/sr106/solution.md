```bash
mkdir -p /opt/loadtest/k6
cat <<'EOF' > /opt/loadtest/k6/gql.js
import http from 'k6/http';
export const options = { vus: 53, duration: '30s' };
export default function () { http.get('http://localhost/gql'); }
EOF
```
