#!/bin/bash

source ktest/menv.sh

test_abc_cmds() {
    log_info "Running abc cmds in `pv id`"
}

test_abc() {
    export id="abc-$(rand_str)"
    ktest menv \
        test_abc_cmds
}

test_def_cmds() {
    log_info "Running def cmds in `pv id`"
}

test_def() {
    export id="def-$(rand_str)"
    ktest menv \
        test_def_cmds
}

ktest_menv() {
    test_abc &
    test_def &
    wait
}

start_test "$@"

