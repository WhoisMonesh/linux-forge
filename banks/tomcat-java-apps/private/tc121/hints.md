Inspect `/opt/tomcat-accounts/conf/context.xml` first to locate the drifted setting. Update the line so it enforces `name="jdbc/accountsDS"` without deleting the rest of the file.
