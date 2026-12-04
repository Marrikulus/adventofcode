<?php declare(strict_types=1);

$testInput = file_get_contents('../inputs/day4-test2.txt');
$input = file_get_contents('../inputs/day4.txt');

assert(solve1($testInput) === 18);
solve1($input);
// failed too high - 2537
//assert(solve2($testInput) === 0);
//echo solve2($input);

class vec2
{
	public function __construct(
		public int $x,
		public int $y,
	) {}

	public function add(vec2 $a): void
	{
		$this->x += $a->x;
		$this->y += $a->y;
	}
}

function solve1(string $input): int
{
	$w = strpos($input, "\n");
	$h = substr_count($input, "\n")+1;
	$checks = [
		new vec2(-1, 0),
		new vec2(1, 0),
		new vec2(0, -1),
		new vec2(0, 1),
		new vec2(-1, -1),
		new vec2(1, 1),
		new vec2(1, -1),
		new vec2(-1, 1),
	];

	$count = 0;
	$debug = [];
	$debugKeys = [];
	//foreach ($input as $key => $char) {
	for($i = 0; $i < strlen($input); ++$i) {
		$char = $input[$i];
		if($char === "\n"){
			//printf("\n");
			continue;
		}
		if ($char === "X") {
			$str = "X";
			foreach ($checks as $k => $check) {
				$v = indexToVec($i, $w);
				$char2 = nextChar($input, $v, $check, $w, $h);
				$char3 = nextChar($input, $v, $check, $w, $h);
				$char4 = nextChar($input, $v, $check, $w, $h);
				if($char2 !== "M") continue;
				if($char3 !== "A") continue;
				if($char4 !== "S") continue;
				$count += 1;
				if(!isset($debug[$i]))
				{
					$debug[$i] = [];
				}
				$debug[$i][] = [
					'check' => $check,
					'str' => $char.$char2.$char3.$char4,
				];
				$debugKeys[] = $i;
			}
		}
		//printf("%s", $char);
	}

	//var_dump($debug);
	foreach(array_count_values($debugKeys) as $key => $value) {
		if($value > 1) {
			printf("%s: $value\n", $key);
		}
	}

	echo 'Count: '.$count.PHP_EOL;
	return $count;
}

function solve2(string $input): int
{
	return 0;
}

function nextChar(string $input, vec2 $v, vec2 $inc, int $w, int $h): ?string
{
	if($v->x < 0 || $v->y < 0 || $v->x > $w || $v->y > $h) {
		return null;
	}
	$v->add($inc);
	$index = vecToIndex($v, $w, $h);
	if(!isset($input[$index])) return null;
	return $input[$index];
}

function indexToVec($s, $w)
{
	$y = intval($s / ($w+1));
	$x = $s - ($y*($w+1));
	return new vec2($x, $y);
}

function vecToIndex($vec, $w, $h)
{
	return $vec->x + ($vec->y * ($w+1));
}
