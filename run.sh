P=./reva/pkg/storage/fs/posix/idcache/
gofmt -l $P; go vet $P; go test -race -c -o /tmp/ic.test $P; (cd $P; for i in 1 2 3 4 5; do /tmp/ic.test 2>&1 | tail -25 | grep -vE "^$"; done)
git fetch -q --depth 2 origin "$(git rev-parse HEAD)"; git checkout -q HEAD~1 -- ${P}idcache.go
echo "OLD CODE"; for i in 1 2 3; do go test -count=1 $P 2>&1 | grep -E "^ok|^FAIL|\[FAIL\]|could not" | cut -c1-200 | sort | uniq -c | head -8 || true; done
