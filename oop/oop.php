<?php
    class Data {
        private $name;
        private $age;

        function __construct($name, $age) {
            $this->name = $name;
            $this->age = $age;
        }

        function getName() {
            return $this->name;
        }

        function isAdult() {
            return $this->age >= 18 ? "an Adult" : "Not an Adult";
        }
}

    // Membuat objek
    $person1 = new Data("Calvin", 17);
    $person2 = new Data("Chris", 20);

    // Menampilkan output sesuai format
    echo "Hello, " . $person1->getName() . "! You are " . $person1->isAdult() . PHP_EOL;
    echo "<br>";
    echo "Hello, " . $person2->getName() . "! You are " . $person2->isAdult() . PHP_EOL;
?>