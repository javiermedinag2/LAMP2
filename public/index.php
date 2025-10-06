<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>My PHP Application</title>
    <link rel="stylesheet" href="styles.css">
</head>
<body>
    <h1>Welcome to My PHP Application</h1>
    <p>Prueba.</p>
    <?php
        $con = mysqli_connect("db", "root", "root", "basededatos");
        if (mysqli_connect_errno()) {
            echo "Failed to connect to MySQL: " . mysqli_connect_error();
            exit();
        }
        $database = mysqli_select_db($con, "basededatos");
        if (!$database) {
            echo "Error selecting database: " . mysqli_error($con);
            exit();
        }   
        $query = "SELECT * FROM usuarios";
        $result = mysqli_query($con, $query);
        if (!$result) {
            echo "Error executing query: " . mysqli_error($con);
            exit();
        }
        echo "<p>Current date and time: " . date("Y-m-d H:i:s") . "</p>";
        echo "<h1> Usuarios </h1>";
        echo "<p> Listado de usuarios </p>";
        echo "<ul>";
        while ($row = mysqli_fetch_assoc($result)) {
            echo "<li>" . htmlspecialchars($row['nombre']) . "</li>";   
        }
        echo "</ul>";
        mysqli_close($con);
    ?>
