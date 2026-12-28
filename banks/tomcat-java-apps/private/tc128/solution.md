```bash
mkdir -p /opt/tomcat-billing/conf
cat <<'EOF' > /opt/tomcat-billing/conf/context.xml
<Context>
  <Resource name="jdbc/billingDS" auth="Container" type="javax.sql.DataSource" maxTotal="50" maxIdle="10" url="jdbc:postgresql://db.internal:5432/billing" />
</Context>
EOF
```
