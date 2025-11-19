pageextension 80007 "FRI Posted Purchase Invoice" extends "Posted Purchase Invoice"
{
    layout
    {
        addlast(General)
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