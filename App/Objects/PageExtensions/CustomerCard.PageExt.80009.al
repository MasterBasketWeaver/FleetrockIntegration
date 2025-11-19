pageextension 80009 "FRI Customer Card" extends "Customer Card"
{
    layout
    {
        addlast(General)
        {
            field("FRI Source No."; Rec."FRI Source No.")
            {
                ApplicationArea = all;
            }
        }
    }
}