codeunit 80011 "FRI Get Older Repair Orders"
{
    TableNo = "Job Queue Entry";
    Permissions = tabledata "FRI Fleetrock Setup" = r,
    tabledata "FRI Import/Export Entry" = r;



    trigger OnRun()
    var
        FleetrockSetup: Record "FRI Fleetrock Setup";
        GetRepairOrders: Codeunit "FRI Get Repair Orders";
    begin
        FleetrockSetup.Get();
        FleetrockSetup.TestField("Check Repair Order DateFormula");

        GetRepairOrders.SetStartDateTime(CreateDateTime(CalcDate(FleetrockSetup."Check Repair Order DateFormula", Today()), 0T));
        GetRepairOrders.Run(Rec);
        Rec."Parameter String" := 'invoiced';
        GetRepairOrders.SetStartDateTime(CreateDateTime(CalcDate(FleetrockSetup."Check Repair Order DateFormula", Today()), 0T));
        GetRepairOrders.Run(Rec);
    end;

}