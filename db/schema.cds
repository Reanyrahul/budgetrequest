namespace my.request;
using { cuid, managed, Currency, sap.common.CodeList } from '@sap/cds/common';

entity budgetrequest : cuid , managed{
    requestername : String(30);
    employeeID : String(10);
    dept : String(10);
    amount: Integer;
    currency : Currency;
    project : String(10);
    datesubbmited : Date;
    feedback : String;
    JUstification : String;
}
entity Status : cuid , managed{
    currentstatus : String(10);
    currentapprover : String(30);
    employeeID : String(10);
    feedback : String;
}