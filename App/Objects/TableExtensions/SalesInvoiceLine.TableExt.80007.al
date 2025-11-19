tableextension 80007 "FRI Sales Invoice Line" extends "Sales Invoice Line"
{
    fields
    {
        field(80000; "FRI Task/Part Id"; Text[20])
        {
            DataClassification = ToBeClassified;
            Editable = false;
            Caption = 'Task/Part Id';
        }
    }
}