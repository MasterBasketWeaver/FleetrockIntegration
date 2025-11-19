pageextension 80020 "FRI Posted Purch. Inv. Subform" extends "Posted Purch. Invoice Subform"
{
    layout
    {
        addafter(Description)
        {
            field("FRI Description 2"; Rec."Description 2")
            {
                ApplicationArea = all;
            }
        }
    }
}