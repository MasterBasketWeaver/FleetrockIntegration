pageextension 80014 "Customer Ledger Entries" extends "Customer Ledger Entries"
{
    layout
    {
        addlast(Control1)
        {
            field("FRI Load Number"; Rec."FRI Load Number")
            {
                ApplicationArea = All;
            }
        }
    }
}