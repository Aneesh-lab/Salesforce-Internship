
 // 1. LIST - Allows duplicate values
List<String> fruits = new List<String>{
    'Apple', 'Mango', 'Banana', 'Apple'
};

System.debug('Fruits List: ' + fruits);
System.debug('First Fruit: ' + fruits[0]);
System.debug('List Size: ' + fruits.size());


// 2. SET - Does not allow duplicate values
Set<String> cities = new Set<String>{
    'Indore', 'Bhopal', 'Satna', 'Indore'
};

System.debug('Cities Set: ' + cities);
System.debug('Set Size: ' + cities.size());


// 3. MAP - Stores data as Key-Value pairs
Map<Integer, String> students = new Map<Integer, String>{
    101 => 'Rahul',
    102 => 'Aman',
    103 => 'Priya'
};

System.debug('Students Map: ' + students);
System.debug('Student with ID 101: ' + students.get(101));
System.debug('Map Size: ' + students.size());
