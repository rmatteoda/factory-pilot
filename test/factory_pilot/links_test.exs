defmodule FactoryPilot.LinksTest do
  use FactoryPilot.DataCase, async: true

  alias FactoryPilot.Links
  alias FactoryPilot.Links.Link

  @valid %{url: "https://elixir-lang.org", slug: "elixir"}

  test "create_link/1 with valid attrs creates a link" do
    assert {:ok, %Link{url: "https://elixir-lang.org", slug: "elixir"}} =
             Links.create_link(@valid)
  end

  test "create_link/1 without url returns an error on url" do
    assert {:error, changeset} = Links.create_link(%{slug: "nourl"})
    assert %{url: ["can't be blank"]} = errors_on(changeset)
  end

  test "create_link/1 with a duplicate slug returns an error on slug" do
    assert {:ok, _} = Links.create_link(@valid)
    assert {:error, changeset} = Links.create_link(%{@valid | url: "https://hex.pm"})
    assert %{slug: ["has already been taken"]} = errors_on(changeset)
  end

  test "create_link/1 stores the url trimmed with scheme and host lowercased" do
    assert {:ok, %Link{url: "https://example.com/Path"}} =
             Links.create_link(%{url: " HTTPS://Example.com/Path ", slug: "normalized"})
  end

  for url <- ["ftp://example.com", "example.com", "https://", "not a url"] do
    test "create_link/1 rejects #{inspect(url)} with an error on url" do
      assert {:error, changeset} = Links.create_link(%{url: unquote(url), slug: "invalid"})
      assert %{url: ["must be a valid http or https URL"]} = errors_on(changeset)
    end
  end

  for slug <- ["abc", String.duplicate("a", 50), "my-link-2"] do
    test "create_link/1 accepts #{inspect(slug)} as slug" do
      slug = unquote(slug)
      assert {:ok, %Link{slug: ^slug}} = Links.create_link(%{@valid | slug: slug})
    end
  end

  for slug <- [
        "ab",
        String.duplicate("a", 51),
        "Elixir",
        "my_link",
        "my link",
        "ñandu",
        "elixir\n"
      ] do
    test "create_link/1 rejects #{inspect(slug)} with an error on slug" do
      slug = unquote(slug)
      assert {:error, changeset} = Links.create_link(%{@valid | slug: slug})

      assert %{slug: ["must be 3 to 50 lowercase letters, numbers or hyphens"]} =
               errors_on(changeset)

      assert Links.get_link_by_slug(slug) == nil
    end
  end

  test "get_link_by_slug/1 finds an existing link" do
    {:ok, link} = Links.create_link(@valid)
    assert Links.get_link_by_slug("elixir").id == link.id
  end

  test "get_link_by_slug/1 returns nil for an unknown slug" do
    assert Links.get_link_by_slug("missing") == nil
  end

  test "create_link/1 starts the link with zero visits" do
    assert {:ok, %Link{visits: 0}} = Links.create_link(@valid)
    assert Links.get_link_by_slug("elixir").visits == 0
  end

  test "create_link/1 ignores visits in attrs" do
    assert {:ok, %Link{visits: 0}} = Links.create_link(Map.put(@valid, :visits, 10))
    assert Links.get_link_by_slug("elixir").visits == 0
  end

  test "record_visit/1 adds one visit per call to that link only" do
    {:ok, link} = Links.create_link(@valid)
    {:ok, _other} = Links.create_link(%{url: "https://hex.pm", slug: "hex"})

    assert Links.record_visit(link) == :ok
    assert Links.record_visit(link) == :ok

    assert Links.get_link_by_slug("elixir").visits == 2
    assert Links.get_link_by_slug("hex").visits == 0
  end
end
