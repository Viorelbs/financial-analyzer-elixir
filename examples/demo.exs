# Run command: mix run examples/demo.exs

alias FinancialAnalyzer.{TimeSeries, Filter, Aggregate, Visualize}

IO.puts("\n=== Financial Analyzer - Demo ===\n")

IO.puts("Example 1: Simple pipeline\n")

TimeSeries.generate_sample_data("AAPL", 20)
|> Filter.take_last(10)
|> Visualize.print_table()

IO.puts("\nExample 2: Filters and statistics\n")

series = TimeSeries.generate_sample_data("TSLA", 30)

IO.puts("Full data statistics:")
series
|> Aggregate.statistics()
|> Visualize.print_statistics()

IO.puts("Filter bullish days:")
series
|> Filter.bullish_days()
|> Aggregate.statistics()
|> Visualize.print_statistics()

IO.puts("\nExample 3: Mutliple filters pipeline \n")

result =
  "DEMO"
  |> TimeSeries.generate_sample_data(50)
  |> Filter.by_min_close(110.0)
  |> Filter.bullish_days()
  |> Filter.take_last(5)

IO.puts("Filtered data (close > $110, bullish):")
Visualize.print_table(result)
Aggregate.statistics(result) |> Visualize.print_statistics()

IO.puts("\nDemo complet!\n")
