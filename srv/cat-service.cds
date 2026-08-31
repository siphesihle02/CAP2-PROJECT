using my.EmployeeSystem as my from '../db/schema';

  @requires: 'support'
service CatalogService {
    @odata.draft.enabled
     entity Employees as projection on my.Employees;
      
      // {department.ID as department_ID,
      // position.ID as position_ID}
      
     entity Departments as projection on my.Departments;
  entity Positions   as projection on my.Positions;
}
