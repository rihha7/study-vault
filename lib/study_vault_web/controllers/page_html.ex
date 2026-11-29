defmodule StudyVaultWeb.PageHTML do
  @moduledoc """
  This module contains pages rendered by PageController.

  See the `page_html` directory for all templates available.
  """
  use StudyVaultWeb, :html
  import StudyVaultWeb.IconComponents # add list using only: [name: arity, ...]

  embed_templates "page_html/*"


  attr :link, :string, default: "error"
  attr :selected, :boolean, default: false
  attr :icon, :string, default: "home" # suggestion: error icon?
  
  def nav_link(assigns) do
    ~H"""
    <button class={[
      "py-1.5 px-4 text-left rounded-sm flex items-center space-x-2.25",
      @selected and "bg-black text-white" || "cursor-pointer opacity-80 hover:bg-neutral-400/40 hover:opacity-100 ease-hover",
    ]}>
      <%= cond do %>
        <% @icon == "home" -> %> <.home_icon />
        <% @icon == "calendar" -> %> <.calendar_icon />
        <% @icon == "flashcards" -> %> <.flashcards_icon />
        <% @icon == "notes" -> %> <.notes_icon />
        <% @icon == "cloud" -> %> <.cloud_icon />
        <% @icon == "sparkles" -> %> <.sparkles_icon />
        <% @icon == "settings" -> %> <.settings_icon />
        <% @icon == "profile" -> %> <.profile_icon />
      <% end %>

      <span class={[
        "leading-2",
        @icon in ["calendar", "home"] and "mt-0.75",
        @icon == "cloud" and "mt-0.5",
        @icon == "flashcards" and "mt-[1.5px]",
        @icon in ["notes", "sparkles", "settings", "profile"] and "mt-px",
      ]}><%= @link %></span>
    </button>     
    """
  end
end
