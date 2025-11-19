tableextension 80006 "FRI Sales Line" extends "Sales Line"
{
    fields
    {
        field(80000; "FRI Task/Part Id"; Text[20])
        {
            DataClassification = ToBeClassified;
            Editable = false;
            Caption = 'Task/Part Id';
        }
        field(80001; "FRI Updated"; Boolean)
        {
            DataClassification = ToBeClassified;
            Editable = false;
            Caption = 'Updated';
        }
    }
}