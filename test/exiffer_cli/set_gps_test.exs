defmodule ExifferCLI.SetGPSTest do
  use ExUnit.Case

  import MixHelper

  alias Exiffer.JPEG
  alias Exiffer.GPS

  @tag :tmp_dir
  test "it sets date and time", config do
    source = Path.join(File.cwd!(), "test/support/fixtures/with_exif.jpg")

    in_tmp_dir(config, fn ->
      opts = %{
        latitude: "33.5",
        longitude: "22.9",
        altitude: "300"
      }

      ExifferCLI.SetGPS.run(source, "result.jpg", opts)

      %JPEG{} = jpeg = Exiffer.parse("result.jpg")
      {:ok, entry} = JPEG.gps_entry(jpeg)
      {:ok, gps} = GPS.from_entry(entry)

      assert_in_delta(gps.longitude, 22.9, 0.01)
      assert_in_delta(gps.latitude, 33.5, 0.01)
      assert_in_delta(gps.altitude, 300, 0.01)
    end)
  end
end
