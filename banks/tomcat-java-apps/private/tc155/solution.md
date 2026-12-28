```bash
mkdir -p /opt/tomcat-geo/conf
cat <<'EOF' > /opt/tomcat-geo/conf/context.xml
<Context>
  <Resource name="jdbc/geoDS" auth="Container" type="javax.sql.DataSource" maxTotal="50" maxIdle="10" url="jdbc:postgresql://db.internal:5432/geo" />
</Context>
EOF
```
