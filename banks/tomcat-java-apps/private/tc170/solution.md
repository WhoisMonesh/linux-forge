```bash
mkdir -p /opt/tomcat-loyalty/conf
cat <<'EOF' > /opt/tomcat-loyalty/conf/context.xml
<Context>
  <Resource name="jdbc/loyaltyDS" auth="Container" type="javax.sql.DataSource" maxTotal="50" maxIdle="10" url="jdbc:postgresql://db.internal:5432/loyalty" />
</Context>
EOF
```
