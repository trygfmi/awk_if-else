#"!/bin/bash
# ./command_example.sh


file_absolute_path="$(readlink -f "$0")"
echo "$file_absolute_path"

awk 'NF >= 5 {print "oneline:"$0} NF < 5 {print "oneline:not match-"$0}' test.txt

# awk if else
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
