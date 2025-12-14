#!/bin/bash
# ./start_awk_if-else.sh
# "$(find . -type f -name "start_awk_if-else.sh")"


awk 'NF >= 5 {print "oneline:"$0} NF < 5 {print "oneline:not match-"$0}' test.txt

awk '
{
    if (NF >= 5) {
        print "multiple line:" $0
    }
    else {
        print "multiple line:not match-"$0
    }
}
' test.txt
