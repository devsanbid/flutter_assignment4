class Employee {
  final String employeeId;
  final String fullname;
  final String gender;
  final String department;
  final String username;
  final String password;

  Employee({
    required this.employeeId,
    required this.fullname,
    required this.gender,
    required this.department,
    required this.username,
    required this.password,
  });

  static List<Employee> getEmployees() {
    return [
      Employee(employeeId: 'E001', fullname: 'John Doe', gender: 'Male', department: 'IT', username: 'johnd', password: 'pass123'),
      Employee(employeeId: 'E002', fullname: 'Jane Smith', gender: 'Female', department: 'HR', username: 'janes', password: 'pass456'),
      Employee(employeeId: 'E003', fullname: 'Mike Johnson', gender: 'Male', department: 'Finance', username: 'mikej', password: 'pass789'),
      Employee(employeeId: 'E004', fullname: 'Sarah Williams', gender: 'Female', department: 'Marketing', username: 'sarahw', password: 'pass101'),
      Employee(employeeId: 'E005', fullname: 'David Brown', gender: 'Male', department: 'IT', username: 'davidb', password: 'pass202'),
    ];
  }
}