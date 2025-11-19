pageextension 80017 "FRI Posted Purch. Cr.Memo" extends "Posted Purchase Credit Memo"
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