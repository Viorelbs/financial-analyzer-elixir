defmodule FinancialAnalyzer.Visualize do
  @moduledoc """
  Visualization functions for financial time series data
  """

  alias FinancialAnalyzer.TimeSeries

  def print_table(%TimeSeries{symbol: symbol, data: data}) do
    IO.puts("\n=== #{symbol} ===")
    IO.puts("Date       | Close  | Open   | High   | Low")
    IO.puts(String.duplicate("-", 50))

    Enum.each(data, fn point ->
      IO.puts(
        "#{Date.to_string(point.date)} | $#{point.close} | $#{point.open} | " <>
          "$#{point.high} | $#{point.low}"
      )
    end)

    IO.puts("")
  end

  def print_statistics(stats) do
    IO.puts("\n=== Statistical Summary ===")
    IO.puts("Total Data Points:        #{stats.count} trading days")
    IO.puts("Average Closing Price:    $#{stats.avg_close}")
    IO.puts("Minimum Closing Price:    $#{stats.min_close}")
    IO.puts("Maximum Closing Price:    $#{stats.max_close}")
    IO.puts(String.duplicate("=", 50))
    IO.puts("")
  end
end
