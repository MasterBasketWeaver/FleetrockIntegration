codeunit 80013 "FRI Get All Vendor Details"
{
    Permissions = tabledata Vendor = RIM;

    trigger OnRun()
    var
        Vendor: Record Vendor;
        FleetrockMgt: Codeunit "FRI Fleetrock Mgt.";
        SingleInstance: Codeunit "FRI Single Instance";
    begin
        Vendor.SetFilter("FRI Source No.", '<>%1', '');
        if not Vendor.FindSet(true) then
            exit;
        SingleInstance.SetSkipVendorUpdate(true);
        repeat
            if FleetrockMgt.UpdateVendor(Vendor, Vendor."FRI Source No.", false) then
                Vendor.Modify(true);
        until Vendor.Next() = 0;
        SingleInstance.SetSkipVendorUpdate(false);
    end;
}