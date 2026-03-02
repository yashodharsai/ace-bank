---
description: How to run/restart the Ace Bank Lite project
---
// turbo-all

## Prerequisites (already installed)
- **Maven 3.9.12** at `C:\tools\apache-maven-3.9.12`
- **Tomcat 10.1.52** at `C:\tools\apache-tomcat-10.1.52`
- **MySQL 8.0** with database `acebank_lite` (root password: `Sai@9706`)
- **Java 21** (OpenJDK)

## Environment Variables (must be set before Tomcat commands)
These must be set in every PowerShell session before calling Tomcat scripts:
```powershell
$env:CATALINA_HOME = "C:\tools\apache-tomcat-10.1.52"
$env:JAVA_HOME = (Get-Command java).Source -replace '\\bin\\java\.exe$',''
```

---

## Option A: Quick Start (no code changes, just restart Tomcat)

1. Start Tomcat:
```powershell
$env:CATALINA_HOME = "C:\tools\apache-tomcat-10.1.52"; $env:JAVA_HOME = (Get-Command java).Source -replace '\\bin\\java\.exe$',''; C:\tools\apache-tomcat-10.1.52\bin\startup.bat
```

2. Open in Chrome:
```powershell
Start-Process "chrome.exe" "http://localhost:8080/LaceBank/"
```

---

## Option B: Full Rebuild + Restart (after code changes)

1. Stop Tomcat (if running):
```powershell
$env:CATALINA_HOME = "C:\tools\apache-tomcat-10.1.52"; $env:JAVA_HOME = (Get-Command java).Source -replace '\\bin\\java\.exe$',''; C:\tools\apache-tomcat-10.1.52\bin\shutdown.bat
```

2. Build the project with Maven:
```powershell
$env:Path = "C:\tools\apache-maven-3.9.12\bin;$env:Path"; mvn clean package -f d:\bob\pom.xml -DskipTests
```

3. Deploy WAR to Tomcat:
```powershell
Copy-Item "d:\bob\target\LaceBank.war" -Destination "C:\tools\apache-tomcat-10.1.52\webapps\" -Force
```

4. Start Tomcat:
```powershell
$env:CATALINA_HOME = "C:\tools\apache-tomcat-10.1.52"; $env:JAVA_HOME = (Get-Command java).Source -replace '\\bin\\java\.exe$',''; C:\tools\apache-tomcat-10.1.52\bin\startup.bat
```

5. Open in Chrome:
```powershell
Start-Process "chrome.exe" "http://localhost:8080/LaceBank/"
```

---

## Stopping the Project

```powershell
$env:CATALINA_HOME = "C:\tools\apache-tomcat-10.1.52"; $env:JAVA_HOME = (Get-Command java).Source -replace '\\bin\\java\.exe$',''; C:\tools\apache-tomcat-10.1.52\bin\shutdown.bat
```

---

## App URL
**http://localhost:8080/LaceBank/**
