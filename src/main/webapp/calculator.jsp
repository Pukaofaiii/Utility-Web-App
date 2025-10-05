<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="th">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>เครื่องคิดเลข - Utility Web App</title>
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
        }
        h1 {
            color: #333;
            margin-bottom: 10px;
            text-align: center;
            font-size: 2em;
        }
        .subtitle {
            color: #666;
            text-align: center;
            margin-bottom: 30px;
        }
        .form-group {
            margin-bottom: 20px;
        }
        label {
            display: block;
            color: #333;
            margin-bottom: 8px;
            font-weight: 600;
        }
        input[type="number"], select {
            width: 100%;
            padding: 12px;
            border: 2px solid #e0e0e0;
            border-radius: 10px;
            font-size: 16px;
            transition: border-color 0.3s;
        }
        input[type="number"]:focus, select:focus {
            outline: none;
            border-color: #667eea;
        }
        .operation-group {
            display: flex;
            gap: 10px;
            margin-bottom: 25px;
        }
        .operation-btn {
            flex: 1;
            padding: 15px;
            border: 2px solid #e0e0e0;
            background: white;
            border-radius: 10px;
            cursor: pointer;
            font-size: 1.5em;
            transition: all 0.3s;
        }
        .operation-btn:hover {
            background: #f5f5f5;
        }
        .operation-btn.active {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            border-color: #667eea;
        }
        .button-group {
            display: flex;
            gap: 10px;
        }
        button[type="submit"], .back-btn {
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
        button[type="submit"] {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            box-shadow: 0 5px 15px rgba(102, 126, 234, 0.4);
        }
        button[type="submit"]:hover {
            transform: translateY(-2px);
            box-shadow: 0 8px 20px rgba(102, 126, 234, 0.6);
        }
        .back-btn {
            background: #f5f5f5;
            color: #333;
        }
        .back-btn:hover {
            background: #e0e0e0;
        }
    </style>
</head>
<body>
    <div class="container">
        <h1>🔢 เครื่องคิดเลข</h1>
        <p class="subtitle">คำนวณทางคณิตศาสตร์พื้นฐาน</p>

        <form action="calculate" method="post">
            <div class="form-group">
                <label for="num1">ตัวเลขที่ 1:</label>
                <input type="number" id="num1" name="num1" step="any" required>
            </div>

            <div class="form-group">
                <label for="num2">ตัวเลขที่ 2:</label>
                <input type="number" id="num2" name="num2" step="any" required>
            </div>

            <div class="form-group">
                <label>เลือกการดำเนินการ:</label>
                <select name="operation" required>
                    <option value="">-- เลือกการดำเนินการ --</option>
                    <option value="add">➕ บวก (Addition)</option>
                    <option value="subtract">➖ ลบ (Subtraction)</option>
                    <option value="multiply">✖️ คูณ (Multiplication)</option>
                    <option value="divide">➗ หาร (Division)</option>
                </select>
            </div>

            <div class="button-group">
                <a href="index.jsp" class="back-btn">← กลับ</a>
                <button type="submit">คำนวณ</button>
            </div>
        </form>
    </div>
</body>
</html>
