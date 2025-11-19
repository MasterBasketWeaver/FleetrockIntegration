pageextension 80011 "FRI Sales Invoice" extends "Sales Invoice"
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
                    SalesHeaderStaging: Record "FRI Sales Header Staging";
                begin
                    SalesHeaderStaging.DrillDown(Rec."FRI Fleetrock ID");
                end;
            }
            field("FRI Load Number"; Rec."FRI Load Number")
            {
                ApplicationArea = all;
            }
        }
    }
}