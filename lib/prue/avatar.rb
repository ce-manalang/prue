# typed: strict

module Prue
  # A struct representing a single avatar record.
  Avatar = Struct.new(
    :name,
    :gender,
    :age_group,
    :url,
    keyword_init: true
  )
end
