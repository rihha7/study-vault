defmodule StudyVaultWeb.SidebarComponents do
  use Phoenix.Component

  import StudyVaultWeb.IconComponents, only: [
    home_icon: 1, calendar_icon: 1, flashcards_icon: 1, notes_icon: 1, cloud_icon: 1, sparkles_icon: 1, settings_icon: 1, profile_icon: 1, logout_icon: 1,
  ]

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


  def calendar_header(assigns) do
    ~H"""
    <%= for s <- ~w(M T W Th F Sa Su) do %>
      <span class="font-extrabold text-xs text-center flex items-center justify-center"><%= s %></span>
    <% end %>
    """
  end


  def logout_btn(assigns) do
    ~H"""
    <button class="mt-auto cursor-pointer py-0.5 pl-5 pr-0.5 text-left rounded-full flex justify-between items-center space-x-2.25 bg-black text-white border-2 border-black hover:text-black hover:font-semibold hover:bg-white group ease-hover">
      <span class="leading-2 mt-px">Logout?</span>
      <div class="rounded-full p-1.25 bg-white/70 text-black group-hover:bg-black/80 group-hover:text-white">
        <.logout_icon />
      </div>
    </button>
    """
  end
end
