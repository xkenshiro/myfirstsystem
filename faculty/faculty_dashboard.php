<?php
require_once "../config.php";
if (!isset($_SESSION['user']) || ($_SESSION['user']['role'] ?? '') !== 'faculty') {
    header('Location: ../faculty_login.php');
    exit;
}

$fid = $_SESSION['user']['id'];
?>

<!DOCTYPE html>
<html>
<head>
    <title>Faculty Dashboard</title>
    <link rel="stylesheet" href="../assets/css/faculty_style.css">
</head>
<body>

<?php include "sidebar.php"; ?>

<div class="content">
    <h1>Faculty Dashboard</h1>

    <div class="cards">
        <div class="card">Classes Assigned: 
           <?php 
                $fid = $_SESSION['user']['id'];

                $stmt = $pdo->prepare("SELECT COUNT(*) AS total FROM faculty_subjects WHERE faculty_id = ?");
                $stmt->execute([$fid]);
                echo $stmt->fetch(PDO::FETCH_ASSOC)['total'];
            ?>

        </div>

        <div class="card">Unread Notifications: 
            <?php 
                $stmt = $pdo->prepare("SELECT COUNT(*) AS cnt FROM faculty_notifications WHERE faculty_id = ? AND is_read = 0");
                $stmt->execute([$fid]);
                echo $stmt->fetch(PDO::FETCH_ASSOC)['cnt'];
            ?>

        </div>

        <div class="card">Students Handled:
            <?php 
                $stmt = $pdo->prepare("
                    SELECT COUNT(DISTINCT ce.student_id) AS cnt
                    FROM class_enrollments ce
                    JOIN faculty_subjects fs ON ce.faculty_subject_id = fs.id
                    WHERE fs.faculty_id = ?
                ");
                $stmt->execute([$fid]);
                echo $stmt->fetch(PDO::FETCH_ASSOC)['cnt'];
            ?>

        </div>
    </div>

</div>

<script src="../assets/js/faculty_script.js"></script>
</body>
</html>
