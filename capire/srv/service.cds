using db from '../db/schema';
service MyService {
    entity Employees as projection on db.Employees{
        *
        // // Employees [gender = 'male'] as MaleEmployees;
        ,
        company[Salary > 60000] as SalaryEmp
    };
    entity Company as projection on db.Company { * };
}