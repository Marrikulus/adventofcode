<?php

$input = file_get_contents("../inputs/day1.txt");
//$input = ")";
//$input = "()())";
$length = strlen($input);
$floor = 0;
for($i = 0; $i < $length; $i++)
{
    if($input[$i] === '(') {
        $floor += 1;
    }
    else if($input[$i] === ')') {
        $floor -= 1;
    }
    if($floor < 0) {
        echo 'basement: '.($i+1).PHP_EOL;
        break;
    }
}
echo 'Floor:'.$floor.PHP_EOL;