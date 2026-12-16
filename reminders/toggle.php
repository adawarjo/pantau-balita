<?php
/** Tandai pengingat selesai / belum selesai */
require_once dirname(__DIR__) . '/includes/bootstrap.php';
require_login();
require_post();

$rec = find_owned_reminder(post_int('id'));
if (!$rec) {
    not_found();
}
$done = $rec['is_done'] ? 0 : 1;
db()->prepare('UPDATE reminders SET is_done = ?, done_at = ? WHERE id = ? AND user_id = ?')
    ->execute([$done, $done ? date('Y-m-d H:i:s') : null, $rec['id'], current_user_id()]);

if ($done && $rec['category'] === 'imunisasi' && post_int('add_to_immunization') === 1) {
    $title = trim($rec['title']);
    $vaccine = $title;
    $dose = '';
    if (preg_match('/^Imunisasi:\s*(.*?)\s+—\s+(.+)$/u', $title, $matches)) {
        $vaccine = trim($matches[1]);
        $dose = trim($matches[2]);
    } else {
        $vaccine = preg_replace('/^Imunisasi\s*:?\s*/iu', '', $title);
        if (preg_match('/\s+(Dosis(?:\s+.+)?)$/iu', $vaccine, $matches)) {
            $dose = trim($matches[1]);
            $vaccine = trim(substr($vaccine, 0, -strlen($matches[0])));
        }
    }

    $query = http_build_query([
        'child_id' => (int) $rec['child_id'],
        'vaccine' => mb_substr($vaccine ?: $title, 0, 60),
        'dose' => mb_substr($dose, 0, 30),
    ]);
    set_flash('info', 'Pengingat selesai. Periksa dan lengkapi formulir untuk mencatat imunisasi.');
    redirect('immunization/create.php?' . $query);
}

set_flash('success', $done ? 'Pengingat ditandai selesai.' : 'Pengingat diaktifkan kembali.');
redirect(input('back') === 'dashboard' ? 'dashboard.php' : 'reminders/index.php');
