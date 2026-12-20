@echo off
setlocal
cd /d "%~dp0"

git add --all
if errorlevel 1 goto :error

git diff --cached --quiet
if not errorlevel 1 (
	echo No changes to commit.
	exit /b 0
)

set /p "commitMessage=Commit message: "
if not defined commitMessage (
	echo Commit message cannot be empty.
	exit /b 1
)

git commit -m "%commitMessage%" -m "Co-authored-by: Copilot <223556219+Copilot@users.noreply.github.com>"
if errorlevel 1 goto :error

git push origin HEAD
if errorlevel 1 goto :error

echo Changes committed and pushed to origin.
exit /b 0

:error
echo Commit or push failed. Review the git output above.
exit /b 1
