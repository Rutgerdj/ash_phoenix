# SPDX-FileCopyrightText: 2020 ash_phoenix contributors <https://github.com/ash-project/ash_phoenix/graphs.contributors>
#
# SPDX-License-Identifier: MIT

defmodule AshPhoenix.FormTest do
  use ExUnit.Case
  alias AshPhoenix.Form

  alias AshPhoenix.Test.{
    Domain,
    Post
  }

  test "" do
    # The create_with_context sets the context and on the comment resource the context is used to set the `context_text` attribute.
    %{comments: [c]} =
      Post
      |> Form.for_create(:create_with_context,
        params: %{"text" => "bar", "comments" => [%{"text" => "one"}]},
        forms: [
          auto?: true
        ]
      )
      |> Form.submit!()

    # The `context_text` attribute is correctly set:
    assert c.context_text == "foo"

    # Adding the validation throws error
    %{comments: [c]} =
      Post
      |> Form.for_create(:create_with_context_validate,
        params: %{"text" => "bar", "comments" => [%{"text" => "one"}]},
        forms: [
          auto?: true
        ]
      )
      |> Form.submit!()

    assert c.context_text == "foo"
  end
end
