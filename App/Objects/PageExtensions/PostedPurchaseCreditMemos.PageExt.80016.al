pageextension 80016 "FRI Posted Purch. Cr.Memos" extends "Posted Purchase Credit Memos"
{
    layout
    {
        addlast(Control1)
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