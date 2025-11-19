pageextension 80015 "FRI Apply Customer Entries" extends "Apply Customer Entries"
{
    layout
    {
        addafter("Document No.")
        {
            field("FRI Load Number"; Rec."FRI Load Number")
            {
                ApplicationArea = All;
            }
        }
    }
}