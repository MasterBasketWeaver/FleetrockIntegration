pageextension 80003 "FRI Purchase Order List" extends "Purchase Order List"
{
    layout
    {
        addafter("No.")
        {
            field("FRI Fleetrock ID"; Rec."FRI Fleetrock ID")
            {
                ApplicationArea = all;

                trigger OnDrillDown()
                var
                    PurchHeaderStaging: Record "FRI Purch. Header Staging";
                begin
                    PurchHeaderStaging.DrillDown(Rec."FRI Fleetrock ID");
                end;
            }
        }
    }
}