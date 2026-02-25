<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>DocumentD</title>
</head>

<body>
    <?php
    require "connect.php";
    $sql = "SELECT 
    c.Course_ID, 
    c.Course_name, 
    c.Course_credit, 
    rd.Grade
    FROM register_detail rd
    INNER JOIN course c ON rd.Course_ID = c.Course_ID
    INNER JOIN register r ON rd.Regis_ID = r.Regis_ID
    INNER JOIN student s ON r.Student_ID = s.Student_ID
    WHERE s.Student_Fristname = 'สมชาย' 
    AND r.Years = 2564 
    AND r.Term = 1;";
    $stmt = $conn->prepare($sql);
    $stmt->execute();
    ?>


    <table width="1000" border="1">
        <tr>
            <th width="90">
                <div align="center">รหัสนักษา </div>
            </th>
            <th width="140">
                <div align="center">ชื่อรายวิชา </div>
            </th>
            <th width="120">
                <div align="center">หน่วยกิต </div>
            <th width="120">
                <div align="center">เกรด </div>

        </tr>

        <?php
        while ($result = $stmt->fetch(PDO::FETCH_ASSOC)) {
        ?>

            <tr>
                <td>
                    <a href="select1.php?CustomerID=<?php echo $result['Course_ID']; ?>">
                        <?php echo $result["Course_ID"]; ?>
                </td>
                <td>
                    <?php echo $result["Course_name"]; ?>
                </td>

                <td>
                    <?php echo $result["Course_credit"] ?></div>
                </td>
                <td>
                    <?php echo $result["Grade"] ?></div>
                </td>

            </tr>

        <?php
        }
        ?>

    </table>
</body>

</html>