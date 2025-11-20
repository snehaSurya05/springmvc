<html>
<head>
    <title>Register</title>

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

        .register-container {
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

        input[type="text"], input[type="email"], input[type="password"] {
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
            background: #007bff;
            color: white;
            padding: 10px;
            border: none;
            cursor: pointer;
            border-radius: 6px;
            font-size: 16px;
            margin-top: 10px;
        }

        input[type="submit"]:hover {
            background: #0069d9;
        }

        .login-link {
            display: block;
            margin-top: 15px;
            text-align: center;
            color: #007bff;
            text-decoration: none;
        }

        .login-link:hover {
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

    <div class="register-container">

        <h3 class="error-msg">${message}</h3>

        <h1>Register</h1>

        <form action="/register" method="get">

            <label>Username :</label>
            <input type="text" name="username" required>

            <label>Password :</label>
            <input type="text" name="password" required>

            <label>Email :</label>
            <input type="email" name="email" required>

            <input type="submit" value="Register">

            <a class="login-link" href="/">Click here to login</a>

        </form>
    </div>

</body>
</html>
