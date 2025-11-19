tableextension 80009 "FRI Purch. Inv. Line" extends "Purch. Inv. Line"
{
    fields
    {
        field(80000; "FRI Part Id"; Text[20])
        {
            DataClassification = ToBeClassified;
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