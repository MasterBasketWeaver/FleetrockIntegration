codeunit 80010 "FRI Get Claims"
{
    TableNo = "Job Queue Entry";
    Permissions = tabledata "FRI Fleetrock Setup" = R,
    tabledata "FRI Import/Export Entry" = R,
    tabledata "FRI Claim Header" = RIMD,
    tabledata "FRI Claim Line" = RIMD;

    trigger OnRun()
    var
        ImportEntry: Record "FRI Import/Export Entry";
        EventType: Enum "FRI Event Type";
        JsonArry: JsonArray;
        StartDateTime: DateTime;
        URL, Username : Text;
    begin
        EventType := Enum::"FRI Event Type"::Closed;
        ImportEntry.SetRange("Document Type", ImportEntry."Document Type"::Claim);
        ImportEntry.SetRange("Event Type", EventType);
        ImportEntry.SetRange(Success, true);
        if ImportEntry.FindLast() then
            StartDateTime := ImportEntry.SystemCreatedAt;

        if not FleetRockMgt.TryToGetClaims(StartDateTime, EventType, JsonArry, URL, false, Username) then begin
            FleetRockMgt.InsertImportEntry(false, 0, ImportEntry."Document Type"::Claim,
                EventType, Enum::"FRI Direction"::Import, GetLastErrorText(), URL, 'GET', Username);
            exit;
        end;

        if JsonArry.Count() <> 0 then
            ImportClaims(JsonArry, EventType, URL, StartDateTime, Username);
    end;


    local procedure ImportClaims(var JsonArry: JsonArray; EventType: Enum "FRI Event Type"; URL: Text; StartDateTime: DateTime; Username: Text): Boolean
    var
        OrderJsonObj: JsonObject;
        T: JsonToken;
        ImportEntryNo: Integer;
    begin
        foreach T in JsonArry do begin
            OrderJsonObj := T.AsObject();
            if JsonMgt.GetJsonValueAsDateTime(OrderJsonObj, 'date_closed') >= StartDateTime then begin
                ImportEntryNo := 0;
                ClearLastError();
                FleetRockMgt.InsertImportEntry(ImportAsSalesInvoice(OrderJsonObj, ImportEntryNo) and (GetLastErrorText() = ''), ImportEntryNo, Enum::"FRI Import Type"::Claim,
                    EventType, Enum::"FRI Direction"::Import, GetLastErrorText(), URL, 'GET', Username);
            end;
        end;
    end;



    local procedure ImportAsSalesInvoice(var OrderJsonObj: JsonObject; var ImportEntryNo: Integer): Boolean
    var
        GenJnlLine: Record "Gen. Journal Line";
        ClaimHeader: Record "FRI Claim Header";
        Success: Boolean;

        c1: Codeunit 241;
    begin
        if FleetRockMgt.TryToInsertClaimStagingRecords(OrderJsonObj, ImportEntryNo) and ClaimHeader.Get(ImportEntryNo) then begin
            Success := true;
        end;
        exit(Success);
    end;


    local procedure TryToPostInvoice(var SalesHeader: Record "Sales Header"): Boolean
    begin
        Commit();
        exit(Codeunit.Run(Codeunit::"Sales-Post", SalesHeader));
    end;



    var
        FleetRockMgt: Codeunit "FRI Fleetrock Mgt.";
        GetPurchaseOrders: Codeunit "FRI Get Purchase Orders";
        JsonMgt: Codeunit "FRI Json Mgt.";
}