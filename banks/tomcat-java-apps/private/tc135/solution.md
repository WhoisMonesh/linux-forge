```bash
mkdir -p /opt/tomcat-checkout/conf
cat <<'EOF' > /opt/tomcat-checkout/conf/context.xml
<Context>
  <Resource name="jdbc/checkoutDS" auth="Container" type="javax.sql.DataSource" maxTotal="50" maxIdle="10" url="jdbc:postgresql://db.internal:5432/checkout" />
</Context>
EOF
```
