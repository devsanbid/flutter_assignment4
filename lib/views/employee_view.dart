import 'package:assignment4/models/employee_model.dart';
import 'package:flutter/material.dart';

class EmployeeScreen extends StatelessWidget {
  const EmployeeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final employees = Employee.getEmployees();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Employee'),
      ),
      body: ListView.separated(
        itemCount: employees.length,
        separatorBuilder: (context, index) => const Divider(),
        itemBuilder: (context, index) {
          final employee = employees[index];
          return ListTile(
            title: Text('ID: ${employee.employeeId}'),
            subtitle: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Name: ${employee.fullname}'),
                Text('Gender: ${employee.gender}'),
                Text('Department: ${employee.department}'),
                Text('Username: ${employee.username}'),
                Text('Password: ${employee.password}'),
              ],
            ),
            isThreeLine: true,
          );
        },
      ),
    );
  }
}
