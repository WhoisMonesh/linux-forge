```bash
grep -n 'LEGACY_DRIFT_TC287' /etc/systemd/system/tomcat-ledger.service
sed -i 's|LEGACY_DRIFT_TC287|Description=Apache Tomcat for ledger|g' /etc/systemd/system/tomcat-ledger.service
cat /etc/systemd/system/tomcat-ledger.service
```

**Root cause & fix:** The pre-staged file `/etc/systemd/system/tomcat-ledger.service` contained a drifted/misconfigured value (`LEGACY_DRIFT_TC287`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
