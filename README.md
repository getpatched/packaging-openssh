# OpenSSH client packaging

This recipe rebuilds the Debian Trixie amd64 source package `openssh` at `1:10.0p1-7+deb13u4` as `1:10.0p1-7+deb13u4+getpatched1`, without GetPatched patches.

[Package CI](.github/workflows/package-ci.yml) runs on pushes to `main` and builds the targets pinned at the pushed branch tip. These checks use a temporary signed APT repository.

Package CI builds the recipe, verifies a signed APT install, and compares advisory scan results for the distro package and rebuild. The installed smoke test uses `ssh-keygen` to generate an ephemeral Ed25519 key, sign a local message, and verify that changing the message invalidates its signature.

Package CI tests Debian Trixie amd64 userspace in Linux containers that share the runner kernel. This recipe has no kernel-specific test matrix. [GetPatched support scope](https://github.com/getpatched/platform/blob/main/docs/project-policies.md#support-scope)

[Package manifest](package-manifest.json) · [Pinned target](targets/debian/trixie-amd64.json) · [Patch metadata](patches/metadata.json)
