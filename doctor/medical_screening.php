<?php
include("../db_connect.php");

// 1. QUERY: Joining doctor_time_slots to get the actual Admin-set schedule
$query = "SELECT p.*, d.disability_name, b.brgy_name, s.slot_time, s.slot_date 
          FROM pwd p 
          JOIN disability_type d ON p.disability_type = d.id 
          JOIN barangay b ON p.barangay_id = b.id 
          LEFT JOIN doctor_time_slots s ON p.appointment_slot_id = s.id
          WHERE p.status = 'Screening'
          ORDER BY s.slot_date ASC, s.slot_time ASC"; 

$result = $conn->query($query);

/**
 * FIXED Helper function to format the 'slot_time'
 * Handles 6-digit (800900) and 8-digit (15001600) formats.
 * Corrects the 1:00 AM bug by inserting a colon for strtotime compatibility.
 */
function formatSlotRange($slot) {
    if (empty($slot)) return "TBD";
    
    $len = strlen($slot);
    $mid = $len / 2;
    $startStr = substr($slot, 0, $mid);
    $endStr = substr($slot, $mid);

    // Ensure strings like "800" become "8:00" and "1500" become "15:00"
    $formattedStart = substr($startStr, 0, -2) . ":" . substr($startStr, -2);
    $formattedEnd = substr($endStr, 0, -2) . ":" . substr($endStr, -2);

    $start = date("g:i A", strtotime($formattedStart));
    $end = date("g:i A", strtotime($formattedEnd));
    
    return $start . " - " . $end;
}
?>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Medical Screening Queue</title>
    <script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.2/css/all.min.css">
    <style>
        /* --- INTEGRATED NAVBAR STYLING --- */
       .top-nav {
        background: #fff; display: flex; justify-content: flex-start; align-items: center;
        padding: 40px 40px; box-shadow: 0 2px 10px rgba(0,0,0,0.1); position: fixed; 
        top: 0; left: 250px; width: calc(100% - 250px); z-index: 1000; height: 70px;
    }
        .nav-brand-wrapper { display: flex; align-items: center; gap: 15px; }
        .top-nav h1 { margin: 0; color: #1a3a5f; font-size: 22px; font-weight: 700; line-height: 1.2; }
        .nav-sub { font-size: 16px; color: #4b4848; margin: 0; }

        /* --- DASHBOARD WRAPPER --- */
        .dashboard-wrapper { padding: 100px 40px 40px 40px; width: 100%; }
        .content-card {
            background: #fff; border-radius: 12px; padding: 30px;
            box-shadow: 0 4px 20px rgba(0,0,0,0.05); width: 100%;
        }

        /* --- TABLE STYLES --- */
        .main-table { width: 100%; border-collapse: collapse; background: white; }
        .main-table th { text-align: left; padding: 12px 10px; border-bottom: 2px solid #eee; color: #f5f5f5; }
        .main-table td { text-align: left; padding: 15px 10px; border-bottom: 1px solid #eee; }

        .schedule-badge {
            background: #eef2ff;
            color: #4338ca;
            padding: 6px 12px;
            border-radius: 6px;
            font-size: 0.85rem;
            font-weight: 600;
            border: 1px solid #c7d2fe;
            display: inline-block;
        }
        .date-subtext {
            display: block;
            font-size: 0.75rem;
            color: #666;
            margin-top: 4px;
        }

        .clickable-name { color: #000;  text-decoration: none; }
        .clickable-name:hover { color: #0056b3 !important; text-decoration: underline !important; }

        /* --- MODAL STYLES --- */
        .modal { display: none; position: fixed; z-index: 1100; left: 0; top: 0; width: 100%; height: 100%; background: rgba(0,0,0,0.8); overflow-y: auto; }
        .modal-content { background: #f4f4f4; margin: 2% auto; padding: 0; border-radius: 8px; width: 80%; max-width: 1000px; }
        .close { color: #aaa; float: right; font-size: 28px; font-weight: bold; padding: 10px 20px; cursor: pointer; }
        .close:hover { color: black; }
    </style>
</head>
<body>

<header class="top-nav">
    <div class="nav-brand-wrapper">
        <div class="nav-text-stack">
            <h1>Medical Screening Queue</h1>
            <p class="nav-sub">Verified records for registered PWDs.</p>
        </div>
    </div>
</header>

<div class="dashboard-wrapper">
    <main class="content-card">
        <table class="main-table">
            <thead>
                <tr>
                    <th>Applicant Name</th>
                    <th>Disability Type</th>
                    <th>Barangay</th>
                    <th>Screening Schedule</th>
                    <th style="text-align: center;">Action</th>
                </tr>
            </thead>
            <tbody>
                <?php if($result && $result->num_rows > 0): ?>
                    <?php while($row = $result->fetch_assoc()): ?>
                        <tr>
                            <td>
                                <a href="javascript:void(0)" onclick="openViewModal(<?= $row['id'] ?>)" class="clickable-name">
                                    <?= htmlspecialchars($row['last_name'] . ", " . $row['first_name']) ?>
                                </a>
                            </td>
                            <td><?= htmlspecialchars($row['disability_name']) ?></td>
                            <td><?= htmlspecialchars($row['brgy_name']) ?></td>
                            <td>
                                <div class="schedule-badge">
                                    <i class="far fa-clock"></i> 
                                    <?= formatSlotRange($row['slot_time']) ?>
                                </div>
                                <?php if(!empty($row['slot_date'])): ?>
                                    <span class="date-subtext">
                                        <i class="far fa-calendar-alt"></i> 
                                        <?= date("F d, Y", strtotime($row['slot_date'])) ?>
                                    </span>
                                <?php endif; ?>
                            </td>
                            <td style="text-align: center;">
                                <button class="btn-examine" onclick="openAssessmentModal(<?= $row['id'] ?>, '<?= htmlspecialchars($row['last_name'] . ', ' . $row['first_name']) ?>')">
                                    <i class="fas fa-user-md"></i> Examine
                                </button>
                            </td>
                        </tr>
                    <?php endwhile; ?>
                <?php else: ?>
                    <tr>
                        <td colspan="5" style="text-align: center; padding: 50px; color: #adb5bd;">
                            <i class="fas fa-folder-open" style="font-size: 40px; display: block; margin-bottom: 10px;"></i>
                            No applicants currently in the screening queue.
                        </td>
                    </tr>
                <?php endif; ?>
            </tbody>
        </table>
    </main>
</div>

<div id="viewModal" class="modal">
    <div class="modal-content" style="height: 90vh;">
        <span class="close" onclick="closeViewModal()">&times;</span>
        <iframe id="viewFrame" src="" style="width: 100%; height: calc(100% - 60px); border: none;"></iframe>
    </div>
</div>

<div id="assessmentModal" class="modal">
    <div class="modal-content">
        <span class="close" onclick="closeModal()">&times;</span>
        <div id="modalBody" style="padding: 0;">
            <?php include('examine_pwd.php'); ?>
        </div>
    </div>
</div>

<script>
function openViewModal(id) {
    document.getElementById('viewFrame').src = "../view_pwd.php?id=" + id;
    document.getElementById('viewModal').style.display = "block";
}
function closeViewModal() {
    document.getElementById('viewModal').style.display = "none";
    document.getElementById('viewFrame').src = "";
}

function openAssessmentModal(id, name) {
    if(document.getElementById('pwd_id_input')) {
        document.getElementById('pwd_id_input').value = id;
    }
    if(document.getElementById('applicant_name_display')) {
        document.getElementById('applicant_name_display').innerText = name;
    }
    document.getElementById('assessmentModal').style.display = "block";
}

function closeModal() {
    document.getElementById('assessmentModal').style.display = "none";
}

window.onclick = function(event) {
    if (event.target == document.getElementById('viewModal')) closeViewModal();
    if (event.target == document.getElementById('assessmentModal')) closeModal();
}

$(document).ready(function() {
    $('#viewFrame').on('load', function() {
        var iframe = $(this).contents();
        iframe.find('button:contains("Back"), a:contains("Back")').on('click', function(e) {
            e.preventDefault();
            closeViewModal();
        });
    });
});
</script>
</body>
</html>