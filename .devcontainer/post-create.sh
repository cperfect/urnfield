#!/bin/bash

if [ -z "$SSH_SIGNING_KEY" ]; then
	echo "post-create.sh: SSH_SIGNING_KEY is empty, skipping git commit signing setup" >&2
	exit 0
fi

git config --global gpg.format ssh
git config --global user.signingkey "$SSH_SIGNING_KEY"
git config --global commit.gpgsign true
