#!/usr/bin/env bash
set -euo pipefail
base=$1 prs=${2:-}
git clone -q --filter=blob:none "https://github.com/$UPSTREAM.git" src
cd src
git config user.name 'Sabhya Aggarwal'
git config user.email '107678005+SabhyaAggarwal@users.noreply.github.com'
git checkout -q --detach "$base"
: > ../merged
: > ../conflicts
for pr in $prs; do
  n=${pr%%:*} sha=${pr#*:}
  git fetch -q origin "$sha"
  if git merge -q --no-ff -m "Merge #$n" "$sha"; then
    echo "$pr" >> ../merged
    echo "Merged #$n"
  else
    git merge --abort
    echo "$n" >> ../conflicts
    echo "#$n conflicts, left out"
  fi
done
