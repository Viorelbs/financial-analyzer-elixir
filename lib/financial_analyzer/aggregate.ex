defmodule FinancialAnalyzer.Aggregate do
  @moduledoc """
  Aggregate functions for financial time series data
  """

  alias FinancialAnalyzer.TimeSeries

  @doc """
  Calculate statistics: average, min, max closing prices
  """
  def statistics(%TimeSeries{data: data}) when length(data) > 0 do
    closes = Enum.map(data, & &1.close)

    %{
      count: length(data),
      avg_close: calculate_average(closes),
      min_close: Enum.min(closes),
      max_close: Enum.max(closes)
    }
  end

  def statistics(%TimeSeries{data: []}), do: %{count: 0}

  @doc """
  Calculate daily returns as percentage change from previous close
  """
  def daily_returns(%TimeSeries{data: data}) when length(data) > 1 do
    data
    |> Enum.chunk_every(2, 1, :discard)
    |> Enum.map(fn [prev, curr] ->
      return = (curr.close - prev.close) / prev.close * 100
      %{date: curr.date, return: Float.round(return, 2)}
    end)
  end

  def daily_returns(%TimeSeries{data: _}), do: []

  # Helper function to calculate average
  defp calculate_average([]), do: 0.0

  defp calculate_average(list) do
    (Enum.sum(list) / length(list))
    |> Float.round(2)
  end
end
