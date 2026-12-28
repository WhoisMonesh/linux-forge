```bash
mkdir -p /opt/tomcat-ingest/conf
cat <<'EOF' > /opt/tomcat-ingest/conf/context.xml
<Context>
  <Resource name="jdbc/ingestDS" auth="Container" type="javax.sql.DataSource" maxTotal="50" maxIdle="10" url="jdbc:postgresql://db.internal:5432/ingest" />
</Context>
EOF
```
