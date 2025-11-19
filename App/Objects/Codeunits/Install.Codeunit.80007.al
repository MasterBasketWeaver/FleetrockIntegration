codeunit 80007 "FRI Install"
{
    Subtype = Install;

    trigger OnInstallAppPerCompany()
    begin
        Upgrade.UpdateData();
    end;

    var
        Upgrade: Codeunit "FRI Upgrade";
}