pageextension 80013 "FRI Posted Sales Inv. Subform" extends "Posted Sales Invoice Subform"
{
    layout
    {
        addlast(Control1)
        {
            field("FRI Task/Part Id"; Rec."FRI Task/Part Id")
            {
                ApplicationArea = all;
            }
        }
    }
}