permissionset 80000 "FRI Eagle Eye Perms."
{
    Caption = 'Eagle Eye Permissions';
    Assignable = true;
    Permissions = table "FRI Fleetrock Setup" = x,
    table "FRI Purch. Header Staging" = x,
    table "FRI Purch. Line Staging" = x,
    table "FRI Import/Export Entry" = x,
    table "FRI Sales Header Staging" = x,
    table "FRI Task Line Staging" = x,
    table "FRI Part Line Staging" = x,
    table "FRI Claim Header" = x,
    table "FRI Claim Line" = x,
    tabledata "FRI Fleetrock Setup" = rimd,
    tabledata "FRI Purch. Header Staging" = rimd,
    tabledata "FRI Purch. Line Staging" = rimd,
    tabledata "FRI Import/Export Entry" = rimd,
    tabledata "FRI Sales Header Staging" = rimd,
    tabledata "FRI Task Line Staging" = rimd,
    tabledata "FRI Part Line Staging" = rimd,
    tabledata "FRI Claim Header" = rimd,
    tabledata "FRI Claim Line" = rimd;
}