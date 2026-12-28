```bash
grep -n 'LEGACY_DRIFT_TC153' /opt/tomcat-fraud/conf/context.xml
sed -i 's|LEGACY_DRIFT_TC153|name="jdbc/fraudDS"|g' /opt/tomcat-fraud/conf/context.xml
grep -n 'context' /opt/tomcat-fraud/conf/context.xml
```

**Root cause & fix:** The pre-staged file `/opt/tomcat-fraud/conf/context.xml` contained a drifted/misconfigured value (`LEGACY_DRIFT_TC153`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
