```bash
mkdir -p /opt/tomcat-kiosk/conf
cat <<'EOF' > /opt/tomcat-kiosk/conf/context.xml
<Context>
  <Resource name="jdbc/kioskDS" auth="Container" type="javax.sql.DataSource" maxTotal="50" maxIdle="10" url="jdbc:postgresql://db.internal:5432/kiosk" />
</Context>
EOF
```
