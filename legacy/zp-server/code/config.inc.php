<?php

$apiKey = getenv('ZPS_API_KEY');
if ($apiKey === false || $apiKey === '') {
    http_response_code(503);
    exit;
}
define('ZPS_API_KEY', $apiKey);
define('ZPS_VERSION', '16.0.0.0');
define('ZPS_DEBUG', false);
define('ZPS_LOG', false);
define('ZPS_LANGUAGE_CODE', 'de');

?>