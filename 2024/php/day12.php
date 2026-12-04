<?php declare(strict_types=1);

$input = <<<EOT
AAAA
BBCD
BBCC
EEEC
EOT;
echo $input;

$start = microtime(true);
solution($input);
echo "time: ". (microtime(true) - $start).PHP_EOL;



function solution($input)
{
	$map  = Map::fromInput($input);

	echo PHP_EOL;

	$map->each(function($x, $y, $char) {
		echo $char;
	});

	//echo "result: " . count($nums) . PHP_EOL;
	echo PHP_EOL;
}


class Map
{
	public function __construct(
		public $map,
		public int $w,
		public int $h,
	) {}

	public static function fromInput($input)
	{
		$w = strpos($input, "\n");
		$h = substr_count($input, "\n")+1;

		return new Map(
			str_replace("\n", "", $input),
			$w,
			$h,
		);
	}

	public function each(Closure $func)
	{
		for($y = 0; $y < $this->h; $y++) {
			for($x = 0; $x < $this->w; $x++) {
				$func($x, $y, $this->get($x, $y));
			}
		}
	}

	public function get(int $x, int $y)
	{
		if($x < 0 || $x > $this->w || $y < 0 || $y > $this->h) {
			throw new OutOfBoundsException();
		}
		$index =  $x + ($y * $this->w);
		return $this->map[$index];
	}

	public function find(string $char)
	{
		$results = [];
		for ($i = 0; $i < strlen($this->map); $i++) {
			if($char === $this->map[$i]) {
				$results[] = $this->indexToVec($i);
			}
		}

		return $results;
	}

	public function getNeighbors(int $x, int $y, array $exclude = [])
	{

	}

	private function indexToVec($s)
	{
		$y = intval($s / ($this->w));
		$x = $s - ($y*($this->w));
		return [$x, $y];
	}

	private function vecToIndex($x, $y)
	{
		return $x + ($y * ($this->w));
	}
}
