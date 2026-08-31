namespace my.EmployeeSystem;



 entity Departments {
 key ID : String(10);
      name : String(50);
 }
entity Positions {
 key ID    :  String(10);
      name : String(50);
 }

entity Employees {
  key ID           : UUID @default.uuid;
      firstName    : String(50) @mandatory;
      lastName     : String(50)@mandatory;
      email        : String(100)@mandatory;
                  
      phone        : String(10);
                    
      department   : String @mandatory ;
      position     : String @mandatory;
      salary       : Decimal(13,2)
                     @mandatory
                     @assert.range:[0,10000000];
      hireDate     : Date @mandatory;
      isActive     : Boolean default true;
}


entity Books {
  key ID    : Integer;
      title : String;
      stock : Integer;
}
