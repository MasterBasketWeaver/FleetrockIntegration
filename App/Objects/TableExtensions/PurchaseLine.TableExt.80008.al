tableextension 80008 "FRI Purchase Line" extends "Purchase Line"
{
    fields
    {
        field(80000; "FRI Part Id"; Text[20])
        {
            DataClassification = CustomerContent;
            Editable = false;
            Caption = 'Part Id';
        }
        field(80001; "FRI Staging Line Entry No."; Integer)
        {
            DataClassification = CustomerContent;
            Editable = false;
            Caption = 'Staging Line Entry No.';
            TableRelation = "FRI Purch. Line Staging"."Entry No.";
        }
    }
}