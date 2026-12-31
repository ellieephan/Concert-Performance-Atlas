let
    Source = Excel.CurrentWorkbook(){[Name="SourceData"]}[Content],
    Typed = Table.TransformColumnTypes(Source, {{"Region", type text}, {"State", type text}, {"Performances", Int64.Type}, {"Songs", Currency.Type}, {"Fri or Sat", Int64.Type}}),
    Clean = Table.TransformColumns(Typed, {{"Region", Text.Trim, type text}, {"State", Text.Trim, type text}}),
    Checked = if Table.IsEmpty(Table.SelectRows(Clean, each [Performances] = null or [Songs] = null or [Fri or Sat] = null or [Performances] <= 0 or [Songs] < 0 or [Fri or Sat] < 0 or [Fri or Sat] > [Performances] or [Region] = null or [State] = null or [Region] = "" or [State] = "")) then Clean else error "Check the labels, totals and eligible counts in SourceData.",
    Summary = Table.Group(Checked, {"Region", "State"}, {{"Records", each List.Sum([Performances]), Int64.Type}, {"Measure", each List.Sum([Songs]), Currency.Type}, {"Eligible", each List.Sum([Fri or Sat]), Int64.Type}}),
    Ratio = Table.AddColumn(Summary, "Measure per record", each [Measure] / [Records], type number),
    Rate = Table.AddColumn(Ratio, "Eligible share", each [Eligible] / [Records], Percentage.Type),
    Sorted = Table.Sort(Rate, {{"Region", Order.Ascending}, {"Measure", Order.Descending}})
in
    Sorted
