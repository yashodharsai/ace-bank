<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <!DOCTYPE html>
    <html lang="en" data-theme="dark">

    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>${errorTitle} - AceBank</title>
        <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
        <script src="${pageContext.request.contextPath}/js/theme.js"></script>
    </head>

    <body class="error-page">

        <div class="error-box fade-in-up">
            <p class="code">${errorCode}</p>
            <h2>${errorTitle}</h2>
            <p class="msg">${errorMessage}</p>
            <a href="${pageContext.request.contextPath}/home" class="btn-primary">Return to Dashboard</a>
        </div>
    </body>

    </html>