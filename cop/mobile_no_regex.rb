# ruby cop/mobile_no_regex.rb

def valid_indian_mobile?(number)
  # \A and \z anchor the whole string; [6-9] requires a valid first digit,
  # and \d{9} requires exactly nine more digits (10 digits in total).
  !!(number =~ /\A[6-9]\d{9}\z/)
end


puts valid_indian_mobile?("9876543210")       # true
puts valid_indian_mobile?("1234567890")
