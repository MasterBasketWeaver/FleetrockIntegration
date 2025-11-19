tableextension 80001 "FRI Vendor" extends Vendor
{
    fields
    {
        field(80000; "FRI Source No."; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'Source No.';
            Editable = false;
        }
        field(80010; "FRI Export Event Type"; Enum "FRI Event Type")
        {
            DataClassification = CustomerContent;
            Caption = 'Export Event Type';
            Editable = false;
            InitValue = " ";
        }
    }
}