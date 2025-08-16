defmodule VoyagerTest do
  use ExUnit.Case
  doctest Voyager

  test "greets the world" do
    assert Voyager.hello() == :world
  end
end
