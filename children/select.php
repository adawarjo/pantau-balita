<?php
require_once dirname(__DIR__) . '/includes/bootstrap.php';
require_login();
require_post();

$childId = post_int('child_id');
if (!remember_selected_child($childId)) {
    set_flash('error', 'Anak yang dipilih tidak ditemukan.');
    redirect('dashboard.php');
}

// Kembali ke halaman sebelumnya, tetapi hapus filter lama agar pilihan sesi berlaku.
$return = input('return');
$parts = parse_url($return);
$path = is_array($parts) ? ($parts['path'] ?? '') : '';
$base = base_url();
$insideApp = $path !== '' && strpos($path, "\r") === false && strpos($path, "\n") === false
    && ($base === '' ? strpos($path, '/') === 0 : strpos($path, $base . '/') === 0);
if ($insideApp && strpos($path, '..') === false && !isset($parts['host']) && !isset($parts['scheme'])) {
    $query = [];
    parse_str($parts['query'] ?? '', $query);
    unset($query['child_id']);
    $target = $path . ($query ? '?' . http_build_query($query) : '');
    header('Location: ' . $target);
    exit;
}

redirect('dashboard.php');
