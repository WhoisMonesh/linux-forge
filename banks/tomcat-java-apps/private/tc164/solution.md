```bash
grep -n 'LEGACY_DRIFT_TC164' /opt/tomcat-invoice/conf/context.xml
sed -i 's|LEGACY_DRIFT_TC164|name="jdbc/invoiceDS"|g' /opt/tomcat-invoice/conf/context.xml
grep -n 'context' /opt/tomcat-invoice/conf/context.xml
```

**Root cause & fix:** The pre-staged file `/opt/tomcat-invoice/conf/context.xml` contained a drifted/misconfigured value (`LEGACY_DRIFT_TC164`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
