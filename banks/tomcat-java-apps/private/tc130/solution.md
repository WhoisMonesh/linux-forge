```bash
mkdir -p /opt/tomcat-booking/conf
cat <<'EOF' > /opt/tomcat-booking/conf/context.xml
<Context>
  <Resource name="jdbc/bookingDS" auth="Container" type="javax.sql.DataSource" maxTotal="50" maxIdle="10" url="jdbc:postgresql://db.internal:5432/booking" />
</Context>
EOF
```
