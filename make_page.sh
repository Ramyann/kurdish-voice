#!/bin/bash
# Writes index.html forwarding to $1 (the recording page's current address, with its key).
cat > index.html <<HTML
<!doctype html>
<html lang="ckb" dir="rtl">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<meta name="robots" content="noindex">
<meta http-equiv="refresh" content="0; url=$1">
<title>دەنگی کوردی</title>
<style>body{font-family:system-ui,sans-serif;max-width:32rem;margin:4rem auto;padding:0 1rem;line-height:1.6;text-align:center}</style>
</head>
<body>
<p>پەڕەی تۆمارکردن دەکرێتەوە…</p>
<p><a href="$1">ئەگەر نەکرایەوە، لێرە دابگرە</a></p>
<p lang="en" dir="ltr">Opening the recording page… <a href="$1">tap here if it doesn't open</a>.</p>
<script>location.replace("$1");</script>
</body>
</html>
HTML
