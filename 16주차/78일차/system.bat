@echo off
echo.
net use z: \\10.0.0.2\info
echo *******************************************************************
echo                 [윈도우 포렌식 실습 도구]
echo *******************************************************************
echo   - 점검시간                   - 시스템 생존시간
echo   - 실행중인 서비스 목록       - DNS 연결 및 설정파일 정보
echo   - 네트워크 등록정보          - 시작 레지스트리정보
echo   - 네트워크 연결정보          - 계정 및 공유정보
echo   - 개방된 포트정보            - 실행중인 프로세스/DLL정보
echo   - 윈도우 패치정보            - 윈도우 주요실행파일 및 MD5목록
echo   - 인터넷 접속 웹사이트정보   - Recycler 파일 목록
echo   - 인터넷 Cache정보(pdf,doc,xls,hwp,ppt등)
echo *******************************************************************
echo [점검PC이름] %COMPUTERNAME% 시스템 점검결과 > z:\%COMPUTERNAME%.txt
echo.
echo *************************************************************************** >> z:\%COMPUTERNAME%.txt
echo 점검일시 >> z:\%COMPUTERNAME%.txt
echo *************************************************************************** >> z:\%COMPUTERNAME%.txt
date /t >> z:\%COMPUTERNAME%.txt
time /t >> z:\%COMPUTERNAME%.txt
echo *************************************************************************** >> z:\%COMPUTERNAME%.txt
echo *************************************************************************** >> z:\%COMPUTERNAME%.txt
echo DNS 쿼리정보(displaydns) >> z:\%COMPUTERNAME%.txt
echo *************************************************************************** >> z:\%COMPUTERNAME%.txt
ipconfig /displaydns >> z:\%COMPUTERNAME%.txt
echo *************************************************************************** >> z:\%COMPUTERNAME%.txt
echo DNS 설정 파일변조 확인 (hosts) >> z:\%COMPUTERNAME%.txt
echo *************************************************************************** >> z:\%COMPUTERNAME%.txt
type %windir%\system32\drivers\etc\hosts >> z:\%COMPUTERNAME%.txt
echo.
echo *************************************************************************** >> z:\%COMPUTERNAME%.txt
echo 네트워크 정보(ipconfig,arp) >> z:\%COMPUTERNAME%.txt
echo *************************************************************************** >> z:\%COMPUTERNAME%.txt
ipconfig /all >> z:\%COMPUTERNAME%.txt
arp -a >> z:\%COMPUTERNAME%.txt
echo *************************************************************************** >> z:\%COMPUTERNAME%.txt
echo 네트워크 연결정보(netstat -an) >> z:\%COMPUTERNAME%.txt
echo *************************************************************************** >> z:\%COMPUTERNAME%.txt
netstat -an >> z:\%COMPUTERNAME%.txt
echo *************************************************************************** >> z:\%COMPUTERNAME%.txt
echo 계정 및 공유정보(net) >> z:\%COMPUTERNAME%.txt
echo *************************************************************************** >> z:\%COMPUTERNAME%.txt
net user >> z:\%COMPUTERNAME%.txt
net share >> z:\%COMPUTERNAME%.txt
net use z: /del
pause
