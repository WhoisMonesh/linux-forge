```bash
mkdir -p /opt/tomcat-media/conf
cat <<'EOF' > /opt/tomcat-media/conf/context.xml
<Context>
  <Resource name="jdbc/mediaDS" auth="Container" type="javax.sql.DataSource" maxTotal="50" maxIdle="10" url="jdbc:postgresql://db.internal:5432/media" />
</Context>
EOF
```
