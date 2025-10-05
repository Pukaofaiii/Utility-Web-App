<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="th">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Utility Web App - หน้าหลัก</title>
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
            padding: 50px;
            max-width: 600px;
            width: 100%;
            text-align: center;
        }
        h1 {
            color: #333;
            margin-bottom: 15px;
            font-size: 2.5em;
        }
        .subtitle {
            color: #666;
            margin-bottom: 40px;
            font-size: 1.1em;
        }
        .menu {
            display: flex;
            flex-direction: column;
            gap: 20px;
        }
        .menu-item {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            padding: 25px;
            border-radius: 15px;
            text-decoration: none;
            transition: transform 0.3s, box-shadow 0.3s;
            box-shadow: 0 5px 15px rgba(102, 126, 234, 0.4);
        }
        .menu-item:hover {
            transform: translateY(-5px);
            box-shadow: 0 10px 25px rgba(102, 126, 234, 0.6);
        }
        .menu-item h2 {
            font-size: 1.8em;
            margin-bottom: 10px;
        }
        .menu-item p {
            font-size: 1em;
            opacity: 0.9;
        }
        .icon {
            font-size: 3em;
            margin-bottom: 10px;
        }
    </style>
</head>
<body>
    <div class="container">
        <h1>Utility Web App</h1>
        <p class="subtitle">เลือกเครื่องมือที่คุณต้องการใช้งาน</p>

        <div class="menu">
            <a href="calculator.jsp" class="menu-item">
                <div class="icon">🔢</div>
                <h2>เครื่องคิดเลข</h2>
                <p>คำนวณทางคณิตศาสตร์พื้นฐาน (บวก ลบ คูณ หาร)</p>
            </a>

            <a href="converter.jsp" class="menu-item">
                <div class="icon">🔄</div>
                <h2>โปรแกรมแปลงหน่วย</h2>
                <p>แปลงหน่วยต่างๆ เช่น ความยาว อุณหภูมิ</p>
            </a>
        </div>
    </div>
</body>
</html>
