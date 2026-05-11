defmodule AgendaCli.Contacts do
  def add(contacts, name, company, phone, email) do
    new_contact = %{
      id: System.system_time(:millisecond),
      name: name,
      company: company,
      phone: phone,
      email: email
    }

    contacts ++ [new_contact]
  end

  def list(contacts) do
    if Enum.empty?(contacts) do
      IO.puts("Nenhum contato encontrado.")
    else
      Enum.each(contacts, fn contact ->
        print_contact(contact)
      end)
    end
  end

  def show(contacts, id) do
    contact =
      Enum.find(contacts, fn contact ->
        contact.id == id
      end)

    if contact do
      print_contact(contact)
    else
      IO.puts("Contato não encontrado.")
    end
  end

  def search(contacts, field, value) do
    results =
      Enum.filter(contacts, fn contact ->
        contact_value =
          Map.get(contact, field)
          |> String.downcase()

        search_value =
          String.downcase(value)

        String.contains?(contact_value, search_value)
      end)

    if Enum.empty?(results) do
      IO.puts("Nenhum contato encontrado.")
    else
      Enum.each(results, fn contact ->
        print_contact(contact)
      end)
    end
  end

  def edit(contacts, id, params) do
    Enum.map(contacts, fn contact ->
      if contact.id == id do
        updated_contact = %{
          name: params["name"] || contact.name,
          company: params["company"] || contact.company,
          phone: params["phone"] || contact.phone,
          email: params["email"] || contact.email
        }

        Map.merge(contact, updated_contact)
      else
        contact
      end
    end)
  end

  def delete(contacts, id) do
    Enum.reject(contacts, fn contact ->
      contact.id == id
    end)
  end

  defp print_contact(contact) do
    IO.puts("-------------------")
    IO.puts("ID: #{contact.id}")
    IO.puts("Nome: #{contact.name}")
    IO.puts("Empresa: #{contact.company}")
    IO.puts("Telefone: #{contact.phone}")
    IO.puts("Email: #{contact.email}")
  end
end
