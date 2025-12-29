def stock_picker(stocks_arr)
  buy_index = 0
  sell_index = 0
  profit = 0
  stocks_arr.each_index do |low_index|
    stocks_arr[low_index..-1].each_index do |high_index|
      if (stocks_arr[high_index+low_index] - stocks_arr[low_index] > profit)
        buy_index = low_index
        sell_index = high_index+low_index
        profit = stocks_arr[high_index+low_index] - stocks_arr[low_index]
      end
    end
  end
  return [buy_index, sell_index]
end


p stock_picker([17,3,6,9,15,8,6,1,10])