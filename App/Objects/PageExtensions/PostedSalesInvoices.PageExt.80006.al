pageextension 80006 "FRI Posted Sales Invoices" extends "Posted Sales Invoices"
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
                    SalesHeaderStaging: Record "FRI Sales Header Staging";
                begin
                    SalesHeaderStaging.DrillDown(Rec."FRI Fleetrock ID");
                end;
            }
            field("FRI Load Number"; Rec."FRI Load Number")
            {
                ApplicationArea = all;
            }
            field("Pre-Assigned No."; Rec."Pre-Assigned No.")
            {
                ApplicationArea = All;
            }
        }
    }
}