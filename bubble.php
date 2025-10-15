<?php

function bubble(&$arr) {
    $n = count($arr);
    for ($i = 0; $i < $n; $i++) {
        for ($j = 0; $j < $n - $i - 1; $j++) {
            if ($arr[$j] > $arr[$j + 1]) {
                $temp = $arr[$j];
                $arr[$j] = $arr[$j + 1];
                $arr[$j + 1] = $temp;
            }
        }
    }
    return $arr;
}

$label = $argv[1];
$n = intval($argv[2]);
$sum = 0.0;

for ($i = 0; $i < 3; $i++) {
    $arr = array();
    for ($k = 0; $k < $n; $k++) {
        $arr[] = rand(0, $n);
    }

    $start = microtime(true);
    bubble($arr);
    $end = microtime(true);
    $sum += $end - $start;
}

printf("%.9f %s\n", $sum / 3.0, $label);
