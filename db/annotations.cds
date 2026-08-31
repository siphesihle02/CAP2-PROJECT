

using CatalogService as service from '../srv/cat-service';   

annotate service.Employees with {

    @UI.lineItem: [
        { value: firstName, position: 10 },
        { value: lastName,  position: 20 },
        { value: email,     position: 30 },
        { value: department.name, position: 40, label: 'Department' },
        { value: position.name,   position: 50, label: 'Position' },
        { value: salary,    position: 60 },
        { value: hireDate,  position: 70 },
        { value: isActive,  position: 80 }
    ]

    @UI.selectionFields: [
        firstName,
        lastName,
        department,
        position,
        isActive
    ]

    department @Common.ValueList: {
        $Type: 'Common.ValueListType',
        CollectionPath: 'Departments',
        Parameters: [
            {
                $Type: 'Common.ValueListParameterInOut',
                LocalDataProperty: department_ID,
                ValueListProperty: 'ID'
            },
            {
                $Type: 'Common.ValueListParameterDisplayOnly',
                ValueListProperty: 'name'
            }
        ]
    };

    position @Common.ValueList: {
        $Type: 'Common.ValueListType',
        CollectionPath: 'Positions',
        Parameters: [
            {
                $Type: 'Common.ValueListParameterInOut',
                LocalDataProperty: position_ID,
                ValueListProperty: 'ID'
            },
            {
                $Type: 'Common.ValueListParameterDisplayOnly',
                ValueListProperty: 'name'
            }
        ]
    };
};

annotate service.Departments with @UI.lineItem: [
    { value: name, position: 10 }
];




annotate service.Positions with @UI.lineItem: [
    { value: name, position: 10 }
];

