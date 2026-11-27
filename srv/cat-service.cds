using { my.request as my } from '../db/schema';
Service BUdgetrequestService {
    entity budgetrequest as projection on my.budgetrequest;
    entity Status as projection on my.Status;
    action status(
        currentstatus : String(10),
        currentapprover : String(30),
        employeeID : String(10),
        feedback : String
    ) returns {
        ID : UUID;
        currentstatus : String(10);
        currentapprover : String(30);
        employeeID : String(10);
        feedback : String;
    };
}