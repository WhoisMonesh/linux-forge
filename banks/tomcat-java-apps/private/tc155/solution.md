```bash
grep -n 'LEGACY_DRIFT_TC155' /opt/tomcat-geo/conf/context.xml
sed -i 's|LEGACY_DRIFT_TC155|name="jdbc/geoDS"|g' /opt/tomcat-geo/conf/context.xml
grep -n 'context' /opt/tomcat-geo/conf/context.xml
```

**Root cause & fix:** The pre-staged file `/opt/tomcat-geo/conf/context.xml` contained a drifted/misconfigured value (`LEGACY_DRIFT_TC155`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
