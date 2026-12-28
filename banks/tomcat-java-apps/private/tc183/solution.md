```bash
mkdir -p /opt/tomcat-analytics/conf
cat <<'EOF' > /opt/tomcat-analytics/conf/tomcat-users.xml
<tomcat-users>
  <role rolename="manager-script"/>
  <user username="deploy-analytics" password="CHANGE_ME" roles="manager-script"/>
</tomcat-users>
EOF
chmod 0600 /opt/tomcat-analytics/conf/tomcat-users.xml
```
