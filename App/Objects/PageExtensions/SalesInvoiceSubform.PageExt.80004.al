pageextension 80004 "FRI Sales Invoice Subform" extends "Sales Invoice Subform"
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