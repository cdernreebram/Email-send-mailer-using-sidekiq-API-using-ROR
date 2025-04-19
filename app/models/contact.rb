class Contact < ApplicationRecord

    def self.calculate
        p "begin calculate"
        sleep(5.seconds)
        p "finished calculate"
    end

    def calculate
        p "Hello: #{name}"
    end

end
