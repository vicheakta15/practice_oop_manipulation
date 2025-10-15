enum Skill { FLUTTER, DART, OTHER }

class Address {
  String street;
  String city;
  String zipCode;

  Address(this.street, this.city, this.zipCode);
}

class Employee {
  String name;
  double baseSalary;
  List<Skill> skills;
  Address address;
  int yearsOfExperience;

  Employee(this.name, this.baseSalary, this.skills, this.address, this.yearsOfExperience);

  Employee.mobileDeveloper(this.name, this.baseSalary, this.address, this.yearsOfExperience)
      : skills = [Skill.FLUTTER, Skill.DART];

  double computeSalary() {
    double total = 40000 + yearsOfExperience * 2000;
    for (var skill in skills) {
      if (skill == Skill.FLUTTER) total += 5000;
      if (skill == Skill.DART) total += 3000;
      if (skill == Skill.OTHER) total += 1000;
    }
    return total;
  }
}

void main() {
  var addr = Address('123 St', 'Phnom Penh', '12000');
  var emp = Employee.mobileDeveloper('Alice', 60000, addr, 3);
  print(emp.name);
  print(emp.skills);
  print(emp.computeSalary());
}
