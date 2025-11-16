defmodule FinancialAnalyzer.Filter do
  @moduledoc """
  Filter functions for financial time series data
  """

  alias FinancialAnalyzer.TimeSeries

  @doc """
  Filter days with volume greater than or equal to `min_volume`
  """
  def by_min_close(%TimeSeries{data: data} = series, min_close) do
    filtered_data = Enum.filter(data, fn point -> point.close >= min_close end)
    %{series | data: filtered_data}
  end

  @doc """
  Filter days with volume greater than or equal to `min_volume`
  """
  def bullish_days(%TimeSeries{data: data} = series) do
    filtered_data = Enum.filter(data, fn point -> point.close > point.open end)
    %{series | data: filtered_data}
  end

  @doc """
  Filter days with volume less than `min_volume`
  """
  def bearish_days(%TimeSeries{data: data} = series) do
    filtered_data = Enum.filter(data, fn point -> point.close < point.open end)
    %{series | data: filtered_data}
  end

  @doc """
  Take the last `n` data points from the time series
  """
  def take_last(%TimeSeries{data: data} = series, n) do
    %{series | data: Enum.take(data, -n)}
  end
end
