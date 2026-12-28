```bash
grep -n 'LEGACY_DRIFT_TC264' /etc/systemd/system/tomcat-erp.service
sed -i 's|LEGACY_DRIFT_TC264|Description=Apache Tomcat for erp|g' /etc/systemd/system/tomcat-erp.service
cat /etc/systemd/system/tomcat-erp.service
```

**Root cause & fix:** The pre-staged file `/etc/systemd/system/tomcat-erp.service` contained a drifted/misconfigured value (`LEGACY_DRIFT_TC264`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
