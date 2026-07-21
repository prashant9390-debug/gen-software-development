@echo off
echo Creating CodeCraftHub project structure...

mkdir src\main\java\com\codecrafthub\controller 2>nul
mkdir src\main\java\com\codecrafthub\model 2>nul
mkdir src\main\java\com\codecrafthub\service 2>nul
mkdir src\main\java\com\codecrafthub\exception 2>nul
mkdir src\main\resources 2>nul
mkdir target 2>nul

echo.
echo Project structure created successfully!
echo.
echo Next steps:
echo 1. Copy all Java files to their respective folders
echo 2. Copy pom.xml to the root directory
echo 3. Copy application.properties to src\main\resources
echo 4. Run: mvn clean install
echo.
pause