#!/usr/bin/env bash
set -euo pipefail
ssh -V
work=$(mktemp -d)
trap 'rm -rf -- "$work"' EXIT
cd "$work"

ssh-keygen -q -t ed25519 -N '' -f id_ed25519
printf 'ci@example.invalid %s\n' "$(cat id_ed25519.pub)" > allowed_signers
printf '%s\n' 'GetPatched installed OpenSSH test' > message
ssh-keygen -Y sign -f id_ed25519 -n getpatched-ci message
ssh-keygen -Y verify -f allowed_signers -I ci@example.invalid \
  -n getpatched-ci -s message.sig < message

printf '%s\n' 'Changed after signing' >> message
if ssh-keygen -Y verify -f allowed_signers -I ci@example.invalid \
    -n getpatched-ci -s message.sig < message; then
  echo 'OpenSSH unexpectedly accepted a modified message.' >&2
  exit 1
fi
echo 'Installed OpenSSH verified the original signature and rejected the modified message.'
