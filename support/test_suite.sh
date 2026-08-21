#!/bin/bash
# KDE Service Menu PDF - Automated Test Suite
# This script verifies the integrity of the toolset before release.

RED='\033[0;31m'
GREEN='\033[0;32m'
NC='\033[0m' # No Color

echo "===================================================="
echo "   KDE Service Menu PDF - Test Suite v2.5.2"
echo "===================================================="
echo

FAILED=0
TOTAL=0

check_result() {
    TOTAL=$((TOTAL + 1))
    if [ $1 -eq 0 ]; then
        echo -e "  [${GREEN}PASS${NC}] $2"
    else
        echo -e "  [${RED}FAIL${NC}] $2"
        FAILED=$((FAILED + 1))
    fi
}

# 1. Check Syntax
echo "1. Checking Syntax..."
for f in ../bin/*-kdialog; do
    bash -n "$f"
    check_result $? "Syntax check for $(basename "$f")"
done

# 2. Check --help execution (Initialization Test)
echo -e "\n2. Checking Help execution (Initialization)..."
# We need to mock kdialog to avoid windows popping up during tests
export kdialog_bin="true"
for f in ../bin/*-kdialog; do
    # Run in subshell to avoid exit from scripts
    ( bash "$f" --help > /dev/null 2>&1 )
    check_result $? "Help execution for $(basename "$f")"
done

# 3. Check for the common 'shift' bug in for-in loops
echo -e "\n3. Checking for regression bugs (shift in for-in loops)..."
grep -rE "for .* in .*; do|shift" ../bin/*-kdialog | grep "shift" | grep -v "shift #" | grep -v "while" > /dev/null
if [ $? -eq 0 ]; then
    # Some shifts are legitimate (outside loops). Let's do a more targeted check.
    # We look for shift INSIDE a for-in block
    BAD_SHIFTS=$(grep -Pzn 'for .*\n(\s+.*\n)*\s+shift' ../bin/*-kdialog)
    if [ -n "$BAD_SHIFTS" ]; then
        echo -e "  [${RED}FAIL${NC}] Found potential shift bug in for-in loop"
        FAILED=$((FAILED + 1))
    else
        check_result 0 "No 'shift' bugs found in for-in loops"
    fi
else
    check_result 0 "No 'shift' bugs found in for-in loops"
fi

# 4. Check Desktop files integrity
echo -e "\n4. Checking Desktop files integrity..."
for f in ../servicemenus/*.desktop; do
    # Check if all Exec entries point to existing scripts in bin/
    EXECS=$(grep "Exec=" "$f" | sed 's/.*Exec=\([a-zA-Z0-9-]*\).*/\1/' | sort -u)
    MISSING=0
    for e in $EXECS; do
        if [ ! -f "../bin/$e" ]; then
            MISSING=1
            echo "     Missing binary: $e (referenced in $(basename "$f"))"
        fi
    done
    check_result $MISSING "Exec integrity for $(basename "$f")"
done

# 5. Check Language detection robustness
echo -e "\n5. Checking Language detection logic..."
grep -q "lang=\${LANGUAGE:-\$LANG}" ../bin/*-kdialog
check_result $? "Consistent language detection ($LANGUAGE:-$LANG)"

echo -e "\n===================================================="
if [ $FAILED -eq 0 ]; then
    echo -e "   ${GREEN}ALL TESTS PASSED!${NC} Total: $TOTAL tests."
    echo "   The project is ready for release."
else
    echo -e "   ${RED}TESTS FAILED!${NC} Total errors: $FAILED"
    echo "   Please review the failures above."
fi
echo "===================================================="

exit $FAILED
