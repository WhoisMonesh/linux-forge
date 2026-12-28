```bash
mkdir -p /opt/tomcat-maps/conf
cat <<'EOF' > /opt/tomcat-maps/conf/context.xml
<Context>
  <Resource name="jdbc/mapsDS" auth="Container" type="javax.sql.DataSource" maxTotal="50" maxIdle="10" url="jdbc:postgresql://db.internal:5432/maps" />
</Context>
EOF
```
