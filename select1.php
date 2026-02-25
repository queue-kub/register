<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Document</title>
</head>

<body>
    <?php
    require "connect.php";
    $sql = "SELECT * FROM student";
    $stmt = $conn->prepare($sql);
    $stmt->execute();
    ?>


    <table width="1000" border="1">
        <tr>
            <th width="90">
                <div align="center">รหัสนักศึกษา </div>
            </th>
            <th width="140">
                <div align="center">ชื่อ </div>
            </th>
            <th width="120">
                <div align="center">นามสกุล </div>

        </tr>

        <?php
        while ($result = $stmt->fetch(PDO::FETCH_ASSOC)) {
        ?>

            <tr>
                <td>
                    <a href="select1.2.php?CustomerID=<?php echo $result['Student_ID']; ?>">
                        <?php echo $result["Student_ID"]; ?>

                </td>

                <td>
                    <?php echo $result["Student_Fristname"]; ?>
                </td>

                <td><?php echo $result["Student_Lastname"] ?></div>
                </td>

            </tr>

        <?php
        }
        ?>

    </table>
</body>

</html>