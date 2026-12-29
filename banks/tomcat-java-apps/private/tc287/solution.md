```bash
grep -n 'old_tomcat_opt' /etc/systemd/system/tomcat-ledger.service
sed -i 's|old_tomcat_opt|Description=Apache Tomcat for ledger|g' /etc/systemd/system/tomcat-ledger.service
cat /etc/systemd/system/tomcat-ledger.service
```

**Root cause & fix:** The pre-staged file `/etc/systemd/system/tomcat-ledger.service` contained a drifted/misconfigured value (`old_tomcat_opt`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
