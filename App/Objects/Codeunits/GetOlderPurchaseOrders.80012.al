codeunit 80012 "FRI Get Older Purch. Orders"
{
    TableNo = "Job Queue Entry";
    Permissions = tabledata "FRI Fleetrock Setup" = r,
    tabledata "FRI Import/Export Entry" = r;



    trigger OnRun()
    var
        FleetrockSetup: Record "FRI Fleetrock Setup";
        GetPurchaseOrders: Codeunit "FRI Get Purchase Orders";
    begin
        FleetrockSetup.Get();
        FleetrockSetup.TestField("Check Purch. Order DateFormula");

        GetPurchaseOrders.SetStartDateTime(CreateDateTime(CalcDate(FleetrockSetup."Check Purch. Order DateFormula", Today()), 0T));
        GetPurchaseOrders.Run(Rec);
    end;

}