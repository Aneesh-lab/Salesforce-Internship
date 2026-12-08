
 // 1. Traditional For Loop
System.debug('Traditional For Loop:');

for (Integer i = 1; i <= 5; i++) {
    System.debug('Number: ' + i);
}


// 2. For-Each Loop
System.debug('For-Each Loop:');

List<String> fruits = new List<String>{
    'Apple', 'Mango', 'Banana'
};

for (String fruit : fruits) {
    System.debug('Fruit: ' + fruit);
}


// 3. While Loop
System.debug('While Loop:');

Integer count = 1;

while (count <= 5) {
    System.debug('Count: ' + count);
    count++;
}
