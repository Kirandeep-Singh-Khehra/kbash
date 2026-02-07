#!/bin/bash
# run: bash %

# ENV_SET:
#  k_deploy_xxx
#  k_undeploy_xxx
#  k_wait_xxx
#
# TEST:
# k_test_yyy() {
#   needs ppp qqq rrr ...
#   ...
# }

. kbase.sh

export db="db_$$.txt"

needs() { # needs db
    # Exits: 123 if dep not found also print to stdout.
    for arg in "$@"; do
        :
    done
}

locks() {
    # Acquires virtual lock on a resource.
    # Example: name like 'concurrency_group', all in those groups must not run together.
    #  'otel: locks otel-k8s'
    #  'argocd: locks argo-k8s'
    :
}

ktest() {
    local env_name="$1"
    shift
    local test_fns="$@"

    log_info "Starting test in `pv env_name` for `pv id` [$@]"
    run k_deploy_$env_name
    declare -F k_wait_$env_name &>/dev/null && run k_wait_$env_name

    for check in "$@"; do
        run $check
    done
}

push_ktest() {
    push_run ktest "$@"
}

start_test() {
    if declare -F ktest_main &>/dev/null; then
        ktest_main
        exit 0
    fi
    test_fns=$(declare -F | awk '{ print $3 }' | grep "^ktest_")
    log_info "Tests: " $test_fns
    for test_fn in $test_fns; do
        run $test_fn
    done
}

