```bash
grep -n 'LEGACY_DRIFT_TC166' /opt/tomcat-kiosk/conf/context.xml
sed -i 's|LEGACY_DRIFT_TC166|name="jdbc/kioskDS"|g' /opt/tomcat-kiosk/conf/context.xml
grep -n 'context' /opt/tomcat-kiosk/conf/context.xml
```

**Root cause & fix:** The pre-staged file `/opt/tomcat-kiosk/conf/context.xml` contained a drifted/misconfigured value (`LEGACY_DRIFT_TC166`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
