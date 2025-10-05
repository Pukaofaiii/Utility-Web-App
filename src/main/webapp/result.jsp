<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="th">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>ผลลัพธ์ - Utility Web App</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            min-height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
            padding: 20px;
        }
        .container {
            background: white;
            border-radius: 20px;
            box-shadow: 0 20px 60px rgba(0,0,0,0.3);
            padding: 40px;
            max-width: 500px;
            width: 100%;
            text-align: center;
        }
        h1 {
            color: #333;
            margin-bottom: 10px;
            font-size: 2em;
        }
        .subtitle {
            color: #666;
            margin-bottom: 30px;
        }
        .result-box {
            background: #f8f9fa;
            border-radius: 15px;
            padding: 25px;
            margin-bottom: 25px;
            border: 2px solid #e0e0e0;
        }
        .result-label {
            color: #666;
            font-size: 0.9em;
            margin-bottom: 10px;
        }
        .result-value {
            color: #667eea;
            font-size: 2.5em;
            font-weight: bold;
            word-break: break-all;
        }
        .calculation-detail {
            color: #666;
            margin-top: 15px;
            font-size: 1.1em;
        }
        .error-box {
            background: #fee;
            border: 2px solid #fcc;
            color: #c33;
            border-radius: 15px;
            padding: 20px;
            margin-bottom: 25px;
        }
        .error-icon {
            font-size: 3em;
            margin-bottom: 10px;
        }
        .success-icon {
            font-size: 3em;
            margin-bottom: 15px;
        }
        .button-group {
            display: flex;
            gap: 10px;
        }
        .btn {
            flex: 1;
            padding: 15px;
            border: none;
            border-radius: 10px;
            font-size: 1.1em;
            font-weight: 600;
            cursor: pointer;
            transition: transform 0.3s, box-shadow 0.3s;
            text-decoration: none;
            display: inline-block;
            text-align: center;
        }
        .btn-primary {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            box-shadow: 0 5px 15px rgba(102, 126, 234, 0.4);
        }
        .btn-primary:hover {
            transform: translateY(-2px);
            box-shadow: 0 8px 20px rgba(102, 126, 234, 0.6);
        }
        .btn-secondary {
            background: #f5f5f5;
            color: #333;
        }
        .btn-secondary:hover {
            background: #e0e0e0;
        }
    </style>
</head>
<body>
    <div class="container">
        <%
            String error = (String) request.getAttribute("error");
            String result = (String) request.getAttribute("result");
            String detail = (String) request.getAttribute("detail");
            String toolType = (String) request.getAttribute("toolType");
            String backUrl = "calculator.jsp";

            if ("converter".equals(toolType)) {
                backUrl = "converter.jsp";
            }

            if (error != null) {
        %>
            <div class="error-icon">❌</div>
            <h1>เกิดข้อผิดพลาด</h1>
            <div class="error-box">
                <%= error %>
            </div>
        <%
            } else if (result != null) {
        %>
            <div class="success-icon">✅</div>
            <h1>ผลลัพธ์</h1>
            <div class="result-box">
                <div class="result-label">คำตอบ:</div>
                <div class="result-value"><%= result %></div>
                <% if (detail != null) { %>
                    <div class="calculation-detail"><%= detail %></div>
                <% } %>
            </div>
        <%
            } else {
        %>
            <div class="error-icon">⚠️</div>
            <h1>ไม่พบข้อมูล</h1>
            <div class="error-box">
                ไม่พบข้อมูลที่ต้องการแสดงผล
            </div>
        <%
            }
        %>

        <div class="button-group">
            <a href="<%= backUrl %>" class="btn btn-primary">← ทำรายการใหม่</a>
            <a href="index.jsp" class="btn btn-secondary">กลับหน้าหลัก</a>
        </div>
    </div>
</body>
</html>
