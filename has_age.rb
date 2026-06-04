module HasAge
  def has_age(column = :dob)
    define_method(:age) do |at: Time.current|
      dob = public_send(column)
      Age.new(dob).at(at) if dob
    end
  end
end

ActiveSupport.on_load(:active_model) do
  extend HasAge
end


ActiveSupport.on_load(:active_record) do
  extend HasAge
end
