#!/bin/bash

. function.sh

BAR
CODE [U-25] world writable 파일 점검
cat << EOF >> $RESULT
[양호]:  시스템 중요 파일에 world writable 파일이 존재하지 않거나, 존재 시 설정 이유를 확인하고 있는 경우
[취약]:  시스템 중요 파일에 world writable 파일이 존재하나 해당 설정 이유를 확인하고 있지 않는 경우
EOF
BAR

LOGFILE1=/report/U-15.log

cat << EOF > $LOGFILE1
=========================================================
= 아래는 world writable 파일 목록입니다.  확인바랍니다. =
=========================================================

EOF

find / -perm -2 -ls >> $LOGFILE1 2>/dev/null
INFO report 폴더의 U-15.log 파일을 확인해주세요.

cat $RESULT
