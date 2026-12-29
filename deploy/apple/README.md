# Native Apple `container` Profile (macOS 26+ Apple Silicon)

Run the full `linux-forge` real Ubuntu 24.04 lab node natively with Apple's `container` CLI — zero Docker Desktop or OrbStack required.

```bash
brew install container
./lf up --profile apple
./deploy/apple/down.sh          # stop container
./deploy/apple/down.sh --rmi    # also remove local image tag
```

> **Note:** Apple `container 1.8+` throws a `descriptor mismatch` error when overwriting an existing local image tag. `up.sh` removes the previous container and image tag before every rebuild automatically.
