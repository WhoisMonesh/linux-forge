```bash
grep -n 'LEGACY_DRIFT_TC125' /opt/tomcat-assets/conf/context.xml
sed -i 's|LEGACY_DRIFT_TC125|name="jdbc/assetsDS"|g' /opt/tomcat-assets/conf/context.xml
grep -n 'context' /opt/tomcat-assets/conf/context.xml
```

**Root cause & fix:** The pre-staged file `/opt/tomcat-assets/conf/context.xml` contained a drifted/misconfigured value (`LEGACY_DRIFT_TC125`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
