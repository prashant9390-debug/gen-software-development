CodeCraftHub - Developer Learning Platform 🚀

Java Spring Boot License
📋 Table of Contents

    Project Overview
    Features
    Prerequisites
    Installation
    Running the Application
    API Documentation
    Testing the API
    Troubleshooting
    Project Structure
    FAQ

🎯 Project Overview

CodeCraftHub is a beginner-friendly REST API built with Java Spring Boot that helps developers track their learning courses. Perfect for learning REST API development, this project requires no database setup - it stores all data in a simple JSON file!
What Makes This Project Special?

    No Database Required - Uses JSON file storage for simplicity
    Complete CRUD Operations - Create, Read, Update, Delete
    Beginner Friendly - Well-commented code with explanations
    Real-world REST API - Industry-standard practices
    Easy Testing - Simple endpoints to test with any HTTP client

✨ Features
Feature	Description
📚 Course Management	Add, view, update, and delete learning courses
📊 Status Tracking	Track progress: "Not Started", "In Progress", "Completed"
📅 Target Dates	Set and track course completion goals
💾 JSON File Storage	No database configuration needed
🆔 Auto-Generated IDs	Automatic sequential ID assignment starting from 1
⏰ Timestamps	Automatic creation time tracking
✅ Input Validation	Comprehensive validation with helpful error messages
🔒 Error Handling	Robust error handling for all edge cases
🌐 RESTful Design	Standard REST API conventions
📦 Prerequisites
Required Software
Software	Minimum Version	Check Command	Download Link
Java JDK	17 or higher	

java -version

	Adoptium JDK
Maven	3.6 or higher	

mvn -version

	Apache Maven
Optional Tools

    IDE: IntelliJ IDEA (Community Edition), Eclipse, or VS Code
    API Testing: Postman, Insomnia, or cURL

Verify Installation

# Check Java version
java -version
# Expected output: openjdk version "17.x.x" or higher

# Check Maven version
mvn -version
# Expected output: Apache Maven 3.6.x or higher

🚀 Installation
Step 1: Create Project Directory

Windows (Command Prompt):

D:
mkdir codecrafthub
cd codecrafthub

Windows (PowerShell):

New-Item -ItemType Directory -Path D:\codecrafthub
Set-Location D:\codecrafthub

Linux/Mac:

mkdir -p ~/codecrafthub
cd ~/codecrafthub

Step 2: Create Project Structure

Windows (Command Prompt):

mkdir src\main\java\com\codecrafthub\controller
mkdir src\main\java\com\codecrafthub\model
mkdir src\main\java\com\codecrafthub\service
mkdir src\main\java\com\codecrafthub\exception
mkdir src\main