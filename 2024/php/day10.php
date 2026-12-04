<?php declare(strict_types=1);

$testInput1 =
"...0...\n".
"...1...\n".
"...2...\n".
"6543456\n".
"7.....7\n".
"8.....8\n".
"9.....9";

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

$input = $testInput1;

$map = Map::fromInput($input);

$startingPoints = $map->find('0');
foreach($startingPoints as $sp) {
	var_dump($sp);
}

