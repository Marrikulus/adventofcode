<?php declare(strict_types=1);

//$input = "125 17";
$input = "773 79858 0 71 213357 2937 1 3998391";

$start = microtime(true);
solutionold($input, 25);
echo "old time: ". (microtime(true) - $start).PHP_EOL;

$start = microtime(true);
solutionnew($input, 25);
echo "new time: ". (microtime(true) - $start).PHP_EOL;


function solutionold($input, $count)
{
	$nums = explode(' ', $input);
	for ($i = 0; $i < $count; $i++) {
		$nums = iterate($nums);
	}
	echo "result: " . count($nums) . PHP_EOL;
}

function solutionnew($input, int $count)
{
	$nums = explode(' ', $input);
	$nums = array_map('intval', $nums);
	for ($i = 0; $i < $count; $i++) {
		$nums = iterate2($nums);
	}

	echo "result: " . count($nums) . PHP_EOL;
}

function iterate(array $nums): array
{
	$result = [];
	foreach ($nums as $num) {
		if ($num === '0') {
			$result[] = "1";
		}
		else {
			if (($len = strlen($num)) && ($len % 2) === 0) {
				$result = array_merge($result,
					array_map(fn($i) => (string)intval($i),
						str_split($num, $len / 2)));
			}
			else {
				$result[] = (string)(intval($num) * 2024);
			}
		}
	}
	return $result;
}

function iterate2(array $nums): array
{
	$result = [];
	foreach ($nums as $num) {
		if ($num === 0) {
			$result[] = 1;
		}
		else {
			$str = (string)$num;
			$len = (int)log10($num);
			if ($len > 1 && ($len % 2) === 0) {
				//$ble = (string)(10 ** ($len / 2));
				//$tmp = bcdiv($num, $ble);
				//$tmp2 = bcdivmo
				$parts = str_split($str, $len / 2);
				$arr = array_map(fn($i) => intval($i), $parts);
				$result = array_merge($result, $arr);
			}
			else {
				$result[] = $num * 2024;
			}
		}
	}
	return $result;
}

function iterate3(array $nums): array
{
	$result = [];
	foreach ($nums as $num) {
		if ($num === '0') {
			$result[] = "1";
		}
		else if (($len = strlen($num)) && ($len % 2) === 0) {
			$result = array_merge($result,
				array_map(fn($i) => (string)intval($i),
					str_split($num, $len / 2)));
		}
		else {
			$result[] = bcmul($num, '2024');
		}
	}
	return $result;
}
