<?php
include "../config.php";
$fid = $_SESSION['user']['id'];

if (isset($_POST['submit_grade'])) {
    $student_id = $_POST['student_id'];
    $fsid = $_POST['fsid'];
    $grade = $_POST['grade'];
    $remarks = $_POST['remarks'];

    $conn->query("
        INSERT INTO grades (student_id, faculty_subject_id, grade, remarks)
        VALUES ('$student_id', '$fsid', '$grade', '$remarks')
        ON DUPLICATE KEY UPDATE grade='$grade', remarks='$remarks'
    ");

    echo "<script>alert('Grade Saved!');</script>";
}
?>

<!DOCTYPE html>
<html>
<head>
    <title>Encode Grades</title>
    <link rel="stylesheet" href="../assets/css/faculty_style.css">
</head>
<body>

<?php include "sidebar.php"; ?>

<div class="content">
    <h1>Encode Grades</h1>

    <form method="GET">
        <label>Select Class:</label>
        <select name="fsid" required>
            <option value="">-- Choose Class --</option>
            <?php
            $q = $conn->query("
                SELECT fs.id, s.code, s.title, y.year_level, b.block_name
                FROM faculty_subjects fs
                JOIN subjects s ON fs.subject_id = s.subject_id
                JOIN year_levels y ON fs.year_id = y.year_id
                JOIN blocks b ON fs.block_id = b.block_id
                WHERE fs.faculty_id='$fid'
            ");

            while ($row = $q->fetch_assoc()):
            ?>
            <option value="<?= $row['id'] ?>"><?= $row['code'] ?> - <?= $row['title'] ?></option>
            <?php endwhile; ?>
        </select>
        <button type="submit">Load Students</button>
    </form>

    <br>

    <?php if (isset($_GET['fsid'])): ?>
        <table>
            <tr>
                <th>Student</th>
                <th>Grade</th>
                <th>Remarks</th>
                <th>Save</th>
            </tr>

            <?php
            $fsid = $_GET['fsid'];
            $students = $conn->query("
                SELECT s.student_id, s.fullname 
                FROM class_enrollments ce
                JOIN students s ON ce.student_id=s.student_id
                WHERE ce.faculty_subject_id='$fsid'
            ");

            while ($row = $students->fetch_assoc()):
            ?>
            <tr>
                <form method="POST">
                    <td><?= $row['fullname'] ?></td>
                    <td><input type="text" name="grade" required></td>
                    <td><input type="text" name="remarks"></td>
                    <td>
                        <input type="hidden" name="student_id" value="<?= $row['student_id'] ?>">
                        <input type="hidden" name="fsid" value="<?= $fsid ?>">
                        <button name="submit_grade" class="btn-save">Save</button>
                    </td>
                </form>
            </tr>
            <?php endwhile; ?>
        </table>
    <?php endif; ?>

</div>
</body>
</html>
