```bash
grep -n 'FROM legacy-base:deprecated' /opt/dockerfiles/dotnet-api/Dockerfile
sed -i 's|FROM legacy-base:deprecated|FROM mcr.microsoft.com/dotnet/aspnet:8.0|g' /opt/dockerfiles/dotnet-api/Dockerfile
head -n 20 /opt/dockerfiles/dotnet-api/Dockerfile
```

**Root cause & fix:** The pre-staged file `/opt/dockerfiles/dotnet-api/Dockerfile` contained a drifted/misconfigured value (`FROM legacy-base:deprecated`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
