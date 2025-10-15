<?php

function fibo($n) {
    if ($n <= 1) {
        return $n;
    }
    return fibo($n - 1) + fibo($n - 2);
}

$label = $argv[1];
$n = intval($argv[2]);
$sum = 0.0;

for ($i = 0; $i < 3; $i++) {
    $start = microtime(true);
    fibo($n);
    $end = microtime(true);
    $sum += $end - $start;
}

printf("%.9f %s\n", $sum / 3.0, $label);
