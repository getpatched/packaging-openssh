# OpenSSH client packaging

This recipe rebuilds the Debian Trixie amd64 source package `openssh` at `1:10.0p1-7+deb13u4` without downstream patches.

[Package CI](.github/workflows/package-ci.yml) runs on pushes to `main` and builds the targets pinned at the pushed branch tip. These checks use a temporary signed APT repository.

Package CI builds the recipe, verifies a signed APT install, and compares advisory scan results for the distro package and rebuild. The installed smoke test uses `ssh-keygen` to generate an ephemeral Ed25519 key, sign a local message, and verify that changing the message invalidates its signature.
