```bash
mkdir -p /opt/tomcat-mobile/conf
cat <<'EOF' > /opt/tomcat-mobile/conf/context.xml
<Context>
  <Resource name="jdbc/mobileDS" auth="Container" type="javax.sql.DataSource" maxTotal="50" maxIdle="10" url="jdbc:postgresql://db.internal:5432/mobile" />
</Context>
EOF
```
