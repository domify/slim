#!/bin/sh
# Full check with the ris compiler named by $RIS (default: ris): format,
# deps, the spec's clauses and proofs, types, unused methods, and the spec
# blocks at the end of slim.ri, which also build programs of their own.
set -eu
cd "$(dirname "$0")"
RIS="${RIS:-ris}"
export IYI_PATH="$PWD:$("$RIS" env IYI_PATH)"
"$RIS" check
