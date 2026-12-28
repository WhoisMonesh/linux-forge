```bash
grep -n 'LEGACY_DRIFT_TC135' /opt/tomcat-checkout/conf/context.xml
sed -i 's|LEGACY_DRIFT_TC135|name="jdbc/checkoutDS"|g' /opt/tomcat-checkout/conf/context.xml
grep -n 'context' /opt/tomcat-checkout/conf/context.xml
```

**Root cause & fix:** The pre-staged file `/opt/tomcat-checkout/conf/context.xml` contained a drifted/misconfigured value (`LEGACY_DRIFT_TC135`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
