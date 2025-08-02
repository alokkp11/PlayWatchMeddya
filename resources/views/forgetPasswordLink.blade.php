<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Document</title>
</head>
<body>

    <form action="" method="POST">
        @csrf
        <input type="email" name="email" value="{{$user_email}}">
        <input type="password" name="password">
        <input type="password" name="password_confirmation">
    
    </form>
</body>
</html>