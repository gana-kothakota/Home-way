<!DOCTYPE html>
<html lang="en">
<head>
    <title>Login Form</title>
    <link rel="stylesheet" href="../css/login_form.css"/>
    <link rel="stylesheet" href="../bootstrap/bootstrap.min.css"/>
    <script src="../js/jq.js"></script>
    <script src="../js/login_form.js"></script>
    <script src="../bootstrap/slim.min.js"></script>
    <script src="../bootstrap/popper.min.js"></script>
    <script src="../bootstrap/bootstrap.min.js"></script>
    <script src="https://kit.fontawesome.com/1286de7a92.js" crossorigin="anonymous"></script>
</head>
<body>
    <div class="background">
        <div class="main">
            <h1>Login Form</h1>
            <form>
                <label for="first">Username:</label>
                <input type="text" id="first" name="first" placeholder="Enter your Username">
                <label for="password">Password:</label>
                <input type="password" id="password" name="password" placeholder="Enter your Password">
            </form><br>
            <button id="button">Submit</button>
            <div>
            <a href="registration_form.cfm">Click to register</a>
            </div>
        </div>
    </div>
    <script src="https://code.jquery.com/jquery-3.2.1.min.js"></script>
</body>
</html>
