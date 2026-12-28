```bash
mkdir -p /opt/tomcat-invoice/conf
cat <<'EOF' > /opt/tomcat-invoice/conf/context.xml
<Context>
  <Resource name="jdbc/invoiceDS" auth="Container" type="javax.sql.DataSource" maxTotal="50" maxIdle="10" url="jdbc:postgresql://db.internal:5432/invoice" />
</Context>
EOF
```
