defmodule AgendaCli.Store do
  def load do
    if File.exists?("contacts.json") do
      "contacts.json"
      |> File.read!()
      |> Jason.decode!()
      |> convert_keys()
    else
      []
    end
  end

  def save(contacts) do
    json =
      Jason.encode!(contacts, pretty: true)

    File.write!("contacts.json", json)
  end

  defp convert_keys(contacts) do
    Enum.map(contacts, fn contact ->
      %{
        id: contact["id"],
        name: contact["name"],
        company: contact["company"],
        phone: contact["phone"],
        email: contact["email"]
      }
    end)
  end
end
