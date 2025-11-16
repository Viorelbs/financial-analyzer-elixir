defmodule FinancialAnalyzer.TimeSeries do
  @moduledoc """
  Temporal series dummy data 
  """

  defstruct [:symbol, :data]

  @type data :: %{
          date: Date.t(),
          open: float(),
          high: float(),
          low: float(),
          close: float(),
          volume: integer()
        }

  @type t :: %__MODULE__{
          symbol: String.t(),
          data: [data()]
        }

  @doc """
  Create a new TimeSeries
  """
  def new(symbol, data \\ []) do
    %__MODULE__{symbol: symbol, data: data}
  end

  @doc """
  Generate dummy data
  """
  def generate_sample_data(symbol, days \\ 30) do
    data =
      0..(days - 1)
      |> Enum.map(fn day ->
        base_price = 100.0 + :rand.uniform() * 50
        volatility = 5.0

        open = base_price + (:rand.uniform() - 0.5) * volatility
        high = open + :rand.uniform() * volatility
        low = open - :rand.uniform() * volatility
        close = low + :rand.uniform() * (high - low)
        volume = :rand.uniform(1_000_000) + 500_000

        %{
          date: Date.add(Date.utc_today(), -days + day),
          open: Float.round(open, 2),
          high: Float.round(high, 2),
          low: Float.round(low, 2),
          close: Float.round(close, 2),
          volume: volume
        }
      end)

    new(symbol, data)
  end
end
