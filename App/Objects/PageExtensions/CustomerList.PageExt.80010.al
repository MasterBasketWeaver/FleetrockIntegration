pageextension 80010 "FRI Customer List" extends "Customer List"
{
    layout
    {
        addlast(Control1)
        {
            field("FRI Source No."; Rec."FRI Source No.")
            {
                ApplicationArea = all;
            }
        }
    }
}