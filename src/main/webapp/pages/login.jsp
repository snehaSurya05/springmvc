<html>
<head>
    <title>Login</title>

    <style>
        body {
            font-family: Arial, sans-serif;
            background: #e9f0f4;
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
            margin: 0;
        }

        .login-container {
            background: white;
            padding: 30px 40px;
            border-radius: 12px;
            box-shadow: 0px 4px 15px rgba(0,0,0,0.15);
            width: 350px;
        }

        h1 {
            text-align: center;
            margin-bottom: 25px;
            color: #333;
        }

        label {
            font-size: 15px;
            color: #444;
        }

        input[type="text"], input[type="password"] {
            width: 100%;
            padding: 10px;
            margin-top: 6px;
            margin-bottom: 15px;
            border: 1px solid #ccc;
            border-radius: 6px;
            font-size: 15px;
        }

        input[type="submit"] {
            width: 100%;
            background: #4CAF50;
            color: white;
            padding: 10px;
            border: none;
            cursor: pointer;
            border-radius: 6px;
            font-size: 16px;
            margin-top: 10px;
        }

        input[type="submit"]:hover {
            background: #45a049;
        }

        .register-link {
            display: block;
            margin-top: 15px;
            text-align: center;
            color: #007bff;
            text-decoration: none;
        }

        .register-link:hover {
            text-decoration: underline;
        }

        .error-msg {
            text-align: center;
            color: red;
            margin-bottom: 10px;
            font-size: 16px;
        }
    </style>

</head>

<body>

    <div class="login-container">
        <h3 class="error-msg">${message}</h3>

        <h1>Login</h1>

        <form action="/login" method="get">
            
            <label>Username :</label>
            <input type="text" name="username">

            <label>Password :</label>
            <input type="text" name="password">

            <input type="submit" value="Login">

            <a class="register-link" href="/register-page">Click here to register</a>
        </form>
    </div>

</body>
</html>
