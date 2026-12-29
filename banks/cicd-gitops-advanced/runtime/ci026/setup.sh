#!/usr/bin/env bash
mkdir -p /opt/gitops/gitlab/fiber
cat <<'EOF' > /opt/gitops/gitlab/fiber/.gitlab-ci.yml
---
# Production YAML configuration (gitlab-ci-pipeline-for-fiber | cicd-gitops-advanced/ci026)
stages: [test, build, deploy]
deprecated_ci_target
  stage: test
  script:
    - echo testing fiber
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
