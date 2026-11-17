module Formatters
  class Json < Base
    def header; "{\n"; end
    def footer; "\n}\n"; end
    def separator; ",\n"; end
    def extension; "json"; end

    def format_line(key, value)
      # to_json только для самих строк
      # чтобы Ruby сам разобрался с экранированием кавычек и спецсимволов
      "  #{key.to_s.to_json}: #{value.to_s.to_json}"
    end
  end
end
