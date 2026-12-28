```bash
grep -n 'LEGACY_DRIFT_TC249' /etc/systemd/system/tomcat-blog.service
sed -i 's|LEGACY_DRIFT_TC249|Description=Apache Tomcat for blog|g' /etc/systemd/system/tomcat-blog.service
cat /etc/systemd/system/tomcat-blog.service
```

**Root cause & fix:** The pre-staged file `/etc/systemd/system/tomcat-blog.service` contained a drifted/misconfigured value (`LEGACY_DRIFT_TC249`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
