pageextension 80001 "FRI Vendor List" extends "Vendor List"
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