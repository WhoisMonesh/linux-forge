```bash
mkdir -p /opt/tomcat-orders/conf
cat <<'EOF' > /opt/tomcat-orders/conf/context.xml
<Context>
  <Resource name="jdbc/ordersDS" auth="Container" type="javax.sql.DataSource" maxTotal="50" maxIdle="10" url="jdbc:postgresql://db.internal:5432/orders" />
</Context>
EOF
```
