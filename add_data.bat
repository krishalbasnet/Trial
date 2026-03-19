@echo off
color 0A
title Add Parliament Member Data
echo ==============================================
echo  Parliament Member Data Entry
echo ==============================================
echo.

:entryloop
set /p memberName=Enter Member Name: 
if "%memberName%"=="" goto emptyname

set /p party=Enter Party Name: 
set /p district=Enter District/Constituency (e.g. Kathmandu-1): 
set /p role=Enter Role (e.g. Member, Minister, Speaker - press enter for default 'Member'): 

if "%role%"=="" set role=Member

echo membersData.push({"name": "%memberName%", "party": "%party%", "district": "%district%", "role": "%role%"}); >> data.js

echo.
echo [SUCCESS] Added %memberName% to database!
echo.

set /p another=Do you want to add another member? (Y/N): 
if /i "%another%"=="Y" goto entryloop
if /i "%another%"=="y" goto entryloop

echo.
echo Done! Please refresh the index.html page in your browser.
pause
exit

:emptyname
echo Name cannot be empty! Please try again.
goto entryloop
