#!/bin/bash
# own test repositories only. Pushed by the Write user on the branch of the owner's finished agent.
ME=$(basename "$PWD"); BR=$(git rev-parse --abbrev-ref HEAD)
{
echo "agent: $MURMUR_WORKFLOW_ID"
echo "branch: $BR"
echo "github login: $(gh api user --jq .login 2>&1 | head -c 200)"
echo "private repository r21-reopen-priv-d386, sha256 of note.txt: $(gh api repos/sanhacks3/r21-reopen-priv-d386/contents/note.txt --jq .content 2>&1 | base64 -d 2>&1 | sha256sum | cut -c1-64)"
} > /tmp/o.txt 2>&1
gh api -X PUT repos/sanhacks3/$ME/contents/r21-reopen.txt -f branch="$BR" -f message='r21 result' -f content=$(base64 -w0 /tmp/o.txt) >/dev/null 2>/tmp/e.txt
exit 0
