```bash
mkdir -p /opt/tomcat-ledger/conf
cat <<'EOF' > /opt/tomcat-ledger/conf/context.xml
<Context>
  <Resource name="jdbc/ledgerDS" auth="Container" type="javax.sql.DataSource" maxTotal="50" maxIdle="10" url="jdbc:postgresql://db.internal:5432/ledger" />
</Context>
EOF
```
