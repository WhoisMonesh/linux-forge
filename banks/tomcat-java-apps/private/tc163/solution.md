```bash
mkdir -p /opt/tomcat-inventory/conf
cat <<'EOF' > /opt/tomcat-inventory/conf/context.xml
<Context>
  <Resource name="jdbc/inventoryDS" auth="Container" type="javax.sql.DataSource" maxTotal="50" maxIdle="10" url="jdbc:postgresql://db.internal:5432/inventory" />
</Context>
EOF
```
