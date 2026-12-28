```bash
mkdir -p /opt/tomcat-gateway/conf
cat <<'EOF' > /opt/tomcat-gateway/conf/context.xml
<Context>
  <Resource name="jdbc/gatewayDS" auth="Container" type="javax.sql.DataSource" maxTotal="50" maxIdle="10" url="jdbc:postgresql://db.internal:5432/gateway" />
</Context>
EOF
```
