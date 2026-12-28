```bash
mkdir -p /opt/tomcat-erp/conf
cat <<'EOF' > /opt/tomcat-erp/conf/context.xml
<Context>
  <Resource name="jdbc/erpDS" auth="Container" type="javax.sql.DataSource" maxTotal="50" maxIdle="10" url="jdbc:postgresql://db.internal:5432/erp" />
</Context>
EOF
```
