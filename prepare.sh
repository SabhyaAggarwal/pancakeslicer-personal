#!/usr/bin/env bash
set -euo pipefail
tag=$1 mode=${2:-merged}
git clone -q --filter=blob:none "https://github.com/$UPSTREAM.git" src
cd src
git config user.name 'Sabhya Aggarwal'
git config user.email '107678005+SabhyaAggarwal@users.noreply.github.com'
git checkout -q --detach "$tag"
[ "$mode" = merged ] || exit 0
grep -q sharesExternal server/send_plan.go && { echo "$tag already has multi-color with external"; exit 0; }
for b in $BRANCHES; do
  git fetch -q "https://github.com/$FORK.git" "$b"
  if git merge -q --no-edit FETCH_HEAD; then echo "Merged $b into $tag"; exit 0; fi
  git merge --abort
done
exit 4
