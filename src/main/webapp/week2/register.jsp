<%--
  Created by IntelliJ IDEA.
  User: hjj827
  Date: 2026/3/15
  Time: 23:24
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>第1周作业 - 用户注册</title>
    <style>
        /* 简单的页面样式，让作业更好看，不用改 */
        body {
            font-family: "微软雅黑", Arial, sans-serif;
            background-color: #f0f2f5;
            margin: 0;
            padding: 50px;
        }
        .register-box {
            width: 400px;
            margin: 0 auto;
            background-color: white;
            padding: 30px;
            border-radius: 8px;
            box-shadow: 0 2px 12px rgba(0,0,0,0.1);
        }
        h2 {
            text-align: center;
            color: #333;
            margin-bottom: 30px;
        }
        .form-item {
            margin-bottom: 20px;
        }
        label {
            display: block;
            margin-bottom: 8px;
            color: #666;
            font-weight: bold;
        }
        input {
            width: 100%;
            padding: 10px;
            border: 1px solid #ddd;
            border-radius: 4px;
            box-sizing: border-box;
            font-size: 14px;
        }
        input:focus {
            border-color: #409eff;
            outline: none;
        }
        .btn-submit {
            width: 100%;
            padding: 12px;
            background-color: #409eff;
            color: white;
            border: none;
            border-radius: 4px;
            font-size: 16px;
            cursor: pointer;
            font-weight: bold;
        }
        .btn-submit:hover {
            background-color: #66b1ff;
        }
        .tips {
            text-align: center;
            margin-top: 20px;
            color: #999;
            font-size: 12px;
        }
    </style>
</head>
<body>

<div class="register-box">
    <h2>Java Web 作业 - 用户注册</h2>

    <%--
      表单说明：
      1. method="post"：对应Servlet里的doPost方法
      2. action=""：第1周先留空，仅展示页面；第2周写好处理注册的Servlet后，改成 action="/项目名/registerServlet"
    --%>
    <form id="registerForm" method="post" action="">
        <div class="form-item">
            <label for="username">姓 名：</label>
            <input type="text" id="username" name="username" placeholder="请输入你的真实姓名">
        </div>

        <div class="form-item">
            <label for="studentId">学 号：</label>
            <input type="text" id="studentId" name="studentId" placeholder="请输入你的学号">
        </div>

        <div class="form-item">
            <label for="password">密 码：</label>
            <input type="password" id="password" name="password" placeholder="请设置密码">
        </div>

        <div class="form-item">
            <label for="confirmPwd">确认密码：</label>
            <input type="password" id="confirmPwd" name="confirmPwd" placeholder="请再次输入密码">
        </div>

        <div class="form-item">
            <label for="email">邮 箱：</label>
            <input type="email" id="email" name="email" placeholder="请输入你的邮箱">
        </div>

        <button type="submit" class="btn-submit">立即注册</button>
    </form>

    <div class="tips">
        第1周作业：仅展示注册页面<br/>
        第2周作业：对接Servlet处理表单数据
    </div>
</div>

<script>
    // 简单的前端校验：提交前检查非空、密码是否一致
    document.getElementById("registerForm").onsubmit = function() {
        const username = document.getElementById("username").value;
        const studentId = document.getElementById("studentId").value;
        const password = document.getElementById("password").value;
        const confirmPwd = document.getElementById("confirmPwd").value;

        if (username === "" || studentId === "" || password === "" || confirmPwd === "") {
            alert("请填写完整信息！");
            return false; // 阻止表单提交
        }

        if (password !== confirmPwd) {
            alert("两次输入的密码不一致！");
            return false;
        }

        // 第1周：校验通过后，仅弹出提示，不实际提交
        alert("注册页面校验通过！\n姓名：" + username + "\n学号：" + studentId);
        return false; // 第2周对接Servlet后，把这行删掉，让表单正常提交
    };
</script>

</body>
</html>
