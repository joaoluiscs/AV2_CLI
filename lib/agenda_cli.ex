defmodule AgendaCli do
  alias AgendaCli.Store
  alias AgendaCli.Contacts

  def main do
    contacts = Store.load()

    loop(contacts)
  end

  defp loop(contacts) do
    IO.puts("\n=== AGENDA CLI ===")

    command =
      IO.gets("agenda> ")
      |> String.trim()

    updated_contacts =
      handle_command(command, contacts)

    loop(updated_contacts)
  end

  defp handle_command("exit", contacts) do
    IO.puts("Encerrando aplicação...")
    System.halt(0)

    contacts
  end

  defp handle_command("list", contacts) do
    Contacts.list(contacts)

    contacts
  end

  defp handle_command("show " <> id_string, contacts) do
    id = String.to_integer(id_string)

    Contacts.show(contacts, id)

    contacts
  end

  defp handle_command("del " <> id_string, contacts) do
    id = String.to_integer(id_string)

    updated_contacts =
      Contacts.delete(contacts, id)

    Store.save(updated_contacts)

    IO.puts("Contato removido.")

    updated_contacts
  end

  defp handle_command("search " <> arguments, contacts) do
    {field, value} = parse_search(arguments)

    Contacts.search(contacts, field, value)

    contacts
  end

  defp handle_command("add " <> arguments, contacts) do
    params = parse_params(arguments)

    updated_contacts =
      Contacts.add(
        contacts,
        params["name"],
        params["company"],
        params["phone"],
        params["email"]
      )

    Store.save(updated_contacts)

    IO.puts("Contato adicionado.")

    updated_contacts
  end

  defp handle_command("edit " <> arguments, contacts) do
    [id_string | rest] =
      String.split(arguments, " ", parts: 2)

    id = String.to_integer(id_string)

    params =
      parse_params(Enum.at(rest, 0))

    updated_contacts =
      Contacts.edit(contacts, id, params)

    Store.save(updated_contacts)

    IO.puts("Contato atualizado.")

    updated_contacts
  end

  defp handle_command(_, contacts) do
    IO.puts("Comando inválido.")

    contacts
  end

  defp parse_search("--name " <> value) do
    {:name, value}
  end

  defp parse_search("--phone " <> value) do
    {:phone, value}
  end

  defp parse_search("--email " <> value) do
    {:email, value}
  end

  defp parse_params(arguments) do
    arguments
    |> String.split("--", trim: true)
    |> Enum.map(fn item ->
      item = String.trim(item)

      [key | value_parts] =
        String.split(item, " ")

      value =
        Enum.join(value_parts, " ")

      {key, value}
    end)
    |> Enum.into(%{})
  end
end
