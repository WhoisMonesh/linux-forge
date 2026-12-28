```bash
mkdir -p /opt/tomcat-jobs/conf
cat <<'EOF' > /opt/tomcat-jobs/conf/tomcat-users.xml
<tomcat-users>
  <role rolename="manager-script"/>
  <user username="deploy-jobs" password="CHANGE_ME" roles="manager-script"/>
</tomcat-users>
EOF
chmod 0600 /opt/tomcat-jobs/conf/tomcat-users.xml
```
