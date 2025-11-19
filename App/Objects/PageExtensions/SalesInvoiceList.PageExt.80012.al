pageextension 80012 "FRI Sales Invoice List" extends "Sales Invoice List"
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
        }
        addafter(Amount)
        {
            field("FRI Amount Including VAT"; Rec."Amount Including VAT")
            {
                ApplicationArea = all;
            }
        }
    }
}