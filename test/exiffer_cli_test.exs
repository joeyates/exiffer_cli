defmodule ExifferCliTest do
  use ExUnit.Case
  doctest ExifferCli

  test "greets the world" do
    assert ExifferCli.hello() == :world
  end
end
