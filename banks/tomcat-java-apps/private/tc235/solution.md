```bash
mkdir -p /opt/tomcat-metrics/conf
cat <<'EOF' > /opt/tomcat-metrics/conf/tomcat-users.xml
<tomcat-users>
  <role rolename="manager-script"/>
  <user username="deploy-metrics" password="CHANGE_ME" roles="manager-script"/>
</tomcat-users>
EOF
chmod 0600 /opt/tomcat-metrics/conf/tomcat-users.xml
```
