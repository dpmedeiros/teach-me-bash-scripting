#!/usr/bin/env bash
# Run from any directory with: bash /path/to/check-report.sh ./report.sh
set -eu

run_case() {
    local label=$1 expected_status=$2 expected_file=$3 report=$4
    shift 4
    local status=0 problem=''

    bash -- "$submission" "$@" </dev/null >"$capture/stdout" 2>"$capture/stderr" || status=$?

    if (( status != expected_status )); then
        problem="expected exit $expected_status, got $status"
    elif [[ -s $capture/stdout ]]; then
        problem='standard output contains unexpected data'
    elif (( expected_status != 0 )) && [[ ! -s $capture/stderr ]]; then
        problem='expected a diagnostic on standard error'
    elif [[ -n $expected_file && ! -f $report ]]; then
        problem='expected a report file'
    elif [[ -n $expected_file ]] && ! cmp -s -- "$expected_file" "$report"; then
        problem='report contents differ'
    fi

    cases=$((cases + 1))
    if [[ -z $problem ]]; then
        printf 'PASS  %s\n' "$label"
        return
    fi

    failures=$((failures + 1))
    printf 'FAIL  %s (%s)\n' "$label" "$problem" >&2
    if [[ $problem == 'report contents differ' ]]; then
        diff -u --label expected --label actual -- "$expected_file" "$report" >&2 || :
    fi
}

reject_data() {
    local label=$1 bad_record=$2
    cp -- "$original" "$report"
    # A good first row catches scripts that overwrite the old report before detecting an error.
    printf 'web\tok\n%s\n' "$bad_record" >"$input"
    run_case "$label" 1 "$original" "$report" "$input" "$report"
}

if (( $# != 1 )); then
    printf 'Usage: bash check-report.sh SCRIPT\n' >&2
    exit 2
fi

case $1 in
    /*) submission=$1 ;;
    *)  submission=$PWD/$1 ;;
esac
if [[ ! -f $submission || ! -r $submission ]]; then
    printf 'Cannot read submitted script: %s\n' "$1" >&2
    exit 2
fi

temp_parent=${TMPDIR:-/tmp}
case $temp_parent in
    /*) ;;
    *) temp_parent=$PWD/$temp_parent ;;
esac
scratch=$(mktemp -d -- "$temp_parent/bash-report.XXXXXXXX")
trap 'rm -rf -- "$scratch"' EXIT
trap 'exit 129' HUP
trap 'exit 130' INT
trap 'exit 143' TERM

capture=$scratch/checks
mkdir -- "$capture" "$scratch/work" "$scratch/tmp"
export TMPDIR=$scratch/tmp
cd -- "$scratch/work"
export LC_ALL=C
cases=0
failures=0

input='-build results.tsv'
report='-service totals.tsv'
expected=$capture/expected
original=$capture/original
printf 'previous report\n' >"$original"

printf 'web\tfail\napi_1\tok\nweb\tok\ndb-2\tfail\napi_1\tok\n' >"$input"
printf 'api_1\t2\t0\ndb-2\t1\t1\nweb\t2\t1\n' >"$expected"
run_case 'counts, order, spaces and leading dashes' 0 "$expected" "$report" "$input" "$report"
run_case 'a second run replaces the report' 0 "$expected" "$report" "$input" "$report"

printf 'web\tok\nweb\tfail' >"$input"
printf 'web\t2\t1\n' >"$expected"
run_case 'last record has no final newline' 0 "$expected" "$report" "$input" "$report"

: >"$input"
: >"$expected"
run_case 'empty input publishes an empty report' 0 "$expected" "$report" "$input" "$report"

reject_data 'unknown status preserves the old report' $'web\tbroken'
reject_data 'extra field preserves the old report' $'web\tok\textra'
reject_data 'missing field preserves the old report' 'web'
reject_data 'invalid service name preserves the old report' $'9web\tok'
reject_data 'blank record preserves the old report' ''
cp -- "$original" "$report"
run_case 'missing input preserves the old report' 1 "$original" "$report" missing.tsv "$report"

run_case 'usage with no arguments' 2 '' ''
run_case 'usage with one argument' 2 '' '' "$input"
cp -- "$original" "$report"
run_case 'usage with too many arguments' 2 "$original" "$report" "$input" "$report" extra

printf '%d of %d checks passed.\n' "$((cases - failures))" "$cases"
(( failures == 0 ))
