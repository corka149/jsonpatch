defmodule Jsonpatch.UtilsTest do
  use ExUnit.Case
  doctest Jsonpatch.Utils

  alias Jsonpatch.Utils

  test "Updated destination with invalid path and get an error" do
    path = "/a/x/y/z"
    target = %{"a" => %{"b" => %{"c" => %{"d" => 1}}}}

    assert {:error, {:invalid_path, ["a", "x"]}} =
             Utils.update_destination(target, %{"e" => 1}, path)
  end

  test "Unescape '~' and '/'" do
    assert "unescape~me" = Utils.unescape("unescape~0me")
    assert "unescape/me" = Utils.unescape("unescape~1me")
    assert "unescape~me/" = Utils.unescape("unescape~0me~1")
    assert "unescape~1me" = Utils.unescape("unescape~01me")
  end

  test "Cast only RFC 6901 array indexes" do
    assert {:ok, 0} = Utils.cast_index("0", [], [1, 2])
    assert {:ok, 2} = Utils.cast_index("2", [], [1, 2])

    for fragment <- ["00", "01", "1e0", "1 ", "+1", "-0"] do
      assert {:error, {:invalid_path, ["a", ^fragment]}} =
               Utils.cast_index(fragment, ["a"], [1, 2])
    end
  end
end
