```bash
grep -n 'LEGACY_DRIFT_TC167' /opt/tomcat-ledger/conf/context.xml
sed -i 's|LEGACY_DRIFT_TC167|name="jdbc/ledgerDS"|g' /opt/tomcat-ledger/conf/context.xml
grep -n 'context' /opt/tomcat-ledger/conf/context.xml
```

**Root cause & fix:** The pre-staged file `/opt/tomcat-ledger/conf/context.xml` contained a drifted/misconfigured value (`LEGACY_DRIFT_TC167`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
