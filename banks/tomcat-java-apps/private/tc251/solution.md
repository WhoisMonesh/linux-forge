```bash
grep -n 'LEGACY_DRIFT_TC251' /etc/systemd/system/tomcat-cart.service
sed -i 's|LEGACY_DRIFT_TC251|Description=Apache Tomcat for cart|g' /etc/systemd/system/tomcat-cart.service
cat /etc/systemd/system/tomcat-cart.service
```

**Root cause & fix:** The pre-staged file `/etc/systemd/system/tomcat-cart.service` contained a drifted/misconfigured value (`LEGACY_DRIFT_TC251`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
