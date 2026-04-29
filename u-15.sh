function U-15() {
    echo ""
    echo -e "${BLUE}[Checking] U-15. 파일 및 디렉터리 소유자 설정...${NC}"
    
    echo "----------------------------------------------------------------" >> $RESULT_FILE
    echo " [U-15] 파일 및 디렉터리 소유자 설정" >> $RESULT_FILE
    echo "----------------------------------------------------------------" >> $RESULT_FILE

    local IS_VULN_U15=0
    local TMP_FIND_RESULT=$(mktemp)

    echo -e "${YELLOW}[Info] 전체 시스템을 검색 중입니다. 잠시만 기다려주세요...${NC}"
    
    find / -path /proc -prune -o -path /sys -prune -o -path /dev -prune -o -path /run -prune -o \( -nouser -o -nogroup \) -print > "$TMP_FIND_RESULT" 2>/dev/null

    if [ -s "$TMP_FIND_RESULT" ]; then
        COUNT=$(wc -l < "$TMP_FIND_RESULT")
        
        echo -e "  - ${RED}[취약] 소유자가 없거나 그룹이 없는 파일이 ${COUNT}개 발견되었습니다.${NC}"
        echo "- [취약] 소유자/그룹 없는 파일 $COUNT개 발견" >> $RESULT_FILE
        
        echo "  [발견된 파일 목록]" >> $RESULT_FILE
        head -n 10 "$TMP_FIND_RESULT" >> $RESULT_FILE
        if [ "$COUNT" -gt 10 ]; then
            echo "  ... (외 $((COUNT-10))개)" >> $RESULT_FILE
        fi

        IS_VULN_U15=1
    else
        echo -e "  - 소유자/그룹 없는 파일 미발견: ${GREEN}양호${NC}"
        echo "- [양호] 소유자 및 그룹이 없는 파일이 존재하지 않음" >> $RESULT_FILE
    fi

    rm "$TMP_FIND_RESULT"

    echo "" >> $RESULT_FILE

    if [ $IS_VULN_U15 -eq 0 ]; then
        echo -e "${GREEN}  => [양호] U-15 점검 통과${NC}"
        echo "진단결과: 양호" >> $RESULT_FILE
    else
        echo -e "${RED}  => [취약] U-15 점검 실패 (관리자 확인 필요)${NC}"
        echo "진단결과: 취약" >> $RESULT_FILE
    fi
    echo "" >> $RESULT_FILE
}