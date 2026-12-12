#!/usr/bin/env bash
set -euo pipefail
export LC_ALL=C
ssh -V
work=$(mktemp -d)
trap 'rm -rf -- "$work"' EXIT
(
  cd "$work"

  ssh-keygen -q -t ed25519 -N '' -f id_ed25519
  printf 'ci@example.invalid %s\n' "$(cat id_ed25519.pub)" > allowed_signers
  printf '%s\n' 'GetPatched installed OpenSSH test' > message
  ssh-keygen -Y sign -f id_ed25519 -n getpatched-ci message
  ssh-keygen -Y verify -f allowed_signers -I ci@example.invalid \
    -n getpatched-ci -s message.sig < message

  printf '%s\n' 'Changed after signing' >> message
  status=0
  ssh-keygen -Y verify -f allowed_signers -I ci@example.invalid \
    -n getpatched-ci -s message.sig < message > rejected.txt 2>&1 || status=$?
  if [[ "$status" != 255 ]] || ! grep -Fq 'Signature verification failed: incorrect signature' rejected.txt; then
    cat rejected.txt >&2
    echo "Expected OpenSSH to reject the modified message with status 255, got $status." >&2
    exit 1
  fi
  echo 'Installed OpenSSH verified the original signature and rejected the modified message.'
)
