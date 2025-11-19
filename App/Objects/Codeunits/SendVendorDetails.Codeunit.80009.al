codeunit 80009 "FRI Send Vendor Details"
{

    trigger OnRun()
    var
        Vendor: Record Vendor;
        FleetrockMgt: Codeunit "FRI Fleetrock Mgt.";
    begin
        Vendor.SetFilter("FRI Export Event Type", '%1|%2', Enum::"FRI Event Type"::Created, Enum::"FRI Event Type"::Updated);
        if Vendor.FindSet(true) then
            repeat
                if FleetrockMgt.SendVendorDetails(Vendor, Vendor."FRI Export Event Type") then begin
                    Vendor."FRI Export Event Type" := Enum::"FRI Event Type"::" ";
                    Vendor.Modify(false);
                end;
            until Vendor.Next() = 0;
    end;
}