<?php
# Redirect old blog posts from blog.schiessle.org to schiessle.eu and
# use the right language code, either "de" or "en" 

// --- helper: check if URL exists ---
function url_exists(string $url): bool {
    $ch = curl_init($url);

    curl_setopt_array($ch, [
        CURLOPT_NOBODY => true,          // HEAD request only
        CURLOPT_FOLLOWLOCATION => true,   // follow redirects
        CURLOPT_TIMEOUT => 5,
	CURLOPT_RETURNTRANSFER => true,
        CURLOPT_USERAGENT => 'Mozilla/5.0 (redirect checker)',
    ]);

    curl_exec($ch);

    $httpCode = curl_getinfo($ch, CURLINFO_HTTP_CODE);
    curl_close($ch);

    return $httpCode >= 200 && $httpCode < 300;
}

// --- read parameters safely ---
$y = $_GET['y'] ?? '';
$m = $_GET['m'] ?? '';
$d = $_GET['d'] ?? '';
$slug = $_GET['slug'] ?? '';

// basic validation
if (!preg_match('/^\d{4}$/', $y) ||
    !preg_match('/^\d{2}$/', $m) ||
    !preg_match('/^\d{2}$/', $d) ||
    $slug === '') {
    http_response_code(404);
    exit('Invalid URL');
}

// --- build target URLs ---
$en = "https://schiessle.eu/en/articles/$y/$m/$d/$slug";
$de = "https://schiessle.eu/de/articles/$y/$m/$d/$slug";

// --- decide redirect ---
if (url_exists($en)) {
    header("Location: $en", true, 301);
} else {
    header("Location: $de", true, 301);
}

exit;