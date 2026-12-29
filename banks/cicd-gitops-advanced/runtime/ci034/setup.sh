#!/usr/bin/env bash
mkdir -p /opt/gitops/gitlab/helix
cat <<'EOF' > /opt/gitops/gitlab/helix/.gitlab-ci.yml
---
# Production YAML configuration (gitlab-ci-pipeline-for-helix | cicd-gitops-advanced/ci034)
stages: [test, build, deploy]
deprecated_ci_target
  stage: test
  script:
    - echo testing helix
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
