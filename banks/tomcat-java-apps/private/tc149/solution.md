```bash
mkdir -p /opt/tomcat-finance/conf
cat <<'EOF' > /opt/tomcat-finance/conf/context.xml
<Context>
  <Resource name="jdbc/financeDS" auth="Container" type="javax.sql.DataSource" maxTotal="50" maxIdle="10" url="jdbc:postgresql://db.internal:5432/finance" />
</Context>
EOF
```
