module Formatters
  class Base
    def header; ""; end
    def footer; ""; end
    def separator; "\n"; end
    def extension; "txt"; end

    def format_line(key, value)
      raise NotImplementedError, "Нужно реализовать в подклассе"
    end
  end
end
