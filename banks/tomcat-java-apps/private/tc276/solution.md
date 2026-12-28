```bash
grep -n 'LEGACY_DRIFT_TC276' /etc/systemd/system/tomcat-graphql.service
sed -i 's|LEGACY_DRIFT_TC276|Description=Apache Tomcat for graphql|g' /etc/systemd/system/tomcat-graphql.service
cat /etc/systemd/system/tomcat-graphql.service
```

**Root cause & fix:** The pre-staged file `/etc/systemd/system/tomcat-graphql.service` contained a drifted/misconfigured value (`LEGACY_DRIFT_TC276`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
