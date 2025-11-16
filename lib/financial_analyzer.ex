defmodule FinancialAnalyzer do
  alias FinancialAnalyzer.{TimeSeries, Filter, Aggregate, Visualize}

  @doc """
  Analyze a stock symbol over a given number of days
  """
  def analyze(symbol, days \\ 30) do
    IO.puts("\n=== Analiza pentru #{symbol} ===\n")

    data =
      TimeSeries.generate_sample_data(symbol, days)
      |> Filter.take_last(10)

    Visualize.print_table(data)

    stats = Aggregate.statistics(data)
    Visualize.print_statistics(stats)

    data
  end

  @doc """
  Functional pipeline demo
  """
  def demo do
    IO.puts("\n=== Functional pipeline demo ===\n")

    # Pipeline: generate -> filter -> visualize  -> statistics
    result =
      "Demo"
      |> TimeSeries.generate_sample_data(30)
      |> Filter.bullish_days()
      |> Filter.by_min_close(110.0)
      |> Filter.take_last(5)

    IO.puts("Date filtrate (doar zile bullish cu close > $110):")
    Visualize.print_table(result)

    Aggregate.statistics(result)
    |> Visualize.print_statistics()

    result
  end
end
