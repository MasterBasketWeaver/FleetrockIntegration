pageextension 80000 "FRI Vendor Card" extends "Vendor Card"
{
    layout
    {
        addlast(General)
        {
            field("FRI Source No."; Rec."FRI Source No.")
            {
                ApplicationArea = all;
            }
            field("FRI Export Event Type"; Rec."FRI Export Event Type")
            {
                ApplicationArea = all;
            }
        }
    }
    actions
    {
        addlast(Processing)
        {
            action("FRI Send Vendor Details")
            {
                ApplicationArea = all;
                Caption = 'Send Vendor Details';
                Image = LaunchWeb;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                PromotedOnly = true;

                trigger OnAction()
                begin
                    if FleetrockMgt.SendVendorDetails(Rec, Enum::"FRI Event Type"::Updated) then begin
                        Rec."FRI Export Event Type" := Enum::"FRI Event Type"::" ";
                        Rec.Modify(false);
                        CurrPage.Update();
                    end else
                        Error(GetLastErrorText());
                end;
            }
            action("FRI Get Vendor Details")
            {
                ApplicationArea = all;
                Caption = 'Get Vendor Details';
                Image = Delegate;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                PromotedOnly = true;

                trigger OnAction()
                begin
                    Rec.TestField("FRI Source No.");
                    if FleetrockMgt.UpdateVendor(Rec, Rec."FRI Source No.", false) then
                        Rec.Modify(true);
                end;
            }
        }
    }

    var
        FleetrockMgt: Codeunit "FRI Fleetrock Mgt.";
}