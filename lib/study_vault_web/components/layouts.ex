defmodule StudyVaultWeb.Layouts do
  @moduledoc """
  This module holds layouts and related functionality
  used by your application.
  """
  use StudyVaultWeb, :html

  # Embed all files in layouts/* within this module.
  # The default root.html.heex file contains the HTML
  # skeleton of your application, namely HTML headers
  # and other static content.
  embed_templates "layouts/*"

  @doc """
  Renders your app layout.

  This function is typically invoked from every template,
  and it often contains your application menu, sidebar,
  or similar.

  ## Examples

      <Layouts.app flash={@flash}>
        <h1>Content</h1>
      </Layouts.app>

  """
  attr :flash, :map, required: true, doc: "the map of flash messages"

  attr :current_scope, :map,
    default: nil,
    doc: "the current [scope](https://phoenix.hexdocs.pm/scopes.html)"

  slot :inner_block, required: true

  def app(assigns) do
    ~H"""
    <main class="flex-1 bg-neutral-100/70 text-[0.93rem] tracking-wide">
      <section id="sidebar" class="w-63 h-full fixed top-0 left-0 bg-neutral-300/20 px-2 py-3 flex flex-col font-poppins font-medium">

        <div class="flex items-center text-lg pl-1 py-0.5 group relative space-x-2">
          <.dashboard_logo />
          <p class="font-bold opacity-70">StudyVault</p>
        </div>

        <div class="flex flex-col space-y-7 mt-5">
          <!-- PROGRESS -->
          <div class="flex flex-col space-y-1.25">
            <p class="select-none uppercase text-xs font-jetbrains tracking-wider font-bold ml-2 mb-1.5">Progress</p>
            <.nav_link link="Dashboard" icon="home" selected />
            <.nav_link link="Daily Tracker" icon="calendar" />
          </div>

          <!-- MATERIAL -->
          <div class="flex flex-col space-y-1">
            <p class="select-none uppercase text-xs font-jetbrains tracking-wider font-bold ml-2 mb-1.5">Material</p>
            <.nav_link link="Flashcards" icon="flashcards" />
            <.nav_link link="My Notes" icon="notes" />
            <.nav_link link="Files" icon="cloud" />
            <.nav_link link="AI Assistant" icon="sparkles" />
          </div>

          <!-- ACCOUNT -->
          <div class="flex flex-col space-y-1">
            <p class="select-none uppercase text-xs font-jetbrains tracking-wider font-bold ml-2 mb-1.5">Account</p>
            <.nav_link link="Settings" icon="settings" />
            <.nav_link link="Profile" icon="profile" />
          </div> 
        </div>

        <.logout_btn /> 
      </section>

      <%= render_slot(@inner_block) %>
    </main>
    <!-- <.flash_group flash={@flash} /> -->
    """
  end

  @doc """
  Shows the flash group with standard titles and content.

  ## Examples

      <.flash_group flash={@flash} />
  """
  attr :flash, :map, required: true, doc: "the map of flash messages"
  attr :id, :string, default: "flash-group", doc: "the optional id of flash container"

  def flash_group(assigns) do
    ~H"""
    <div id={@id} aria-live="polite">
      <.flash kind={:info} flash={@flash} />
      <.flash kind={:error} flash={@flash} />

      <.flash
        id="client-error"
        kind={:error}
        title={gettext("We can't find the internet")}
        phx-disconnected={
          show(".phx-client-error #client-error")
          |> JS.remove_attribute("hidden", to: ".phx-client-error #client-error")
        }
        phx-connected={hide("#client-error") |> JS.set_attribute({"hidden", ""})}
        hidden
      >
        {gettext("Attempting to reconnect")}
        <.icon name="hero-arrow-path" class="ml-1 size-3 motion-safe:animate-spin" />
      </.flash>

      <.flash
        id="server-error"
        kind={:error}
        title={gettext("Something went wrong!")}
        phx-disconnected={
          show(".phx-server-error #server-error")
          |> JS.remove_attribute("hidden", to: ".phx-server-error #server-error")
        }
        phx-connected={hide("#server-error") |> JS.set_attribute({"hidden", ""})}
        hidden
      >
        {gettext("Attempting to reconnect")}
        <.icon name="hero-arrow-path" class="ml-1 size-3 motion-safe:animate-spin" />
      </.flash>
    </div>
    """
  end

  @doc """
  Provides dark vs light theme toggle based on themes defined in app.css.

  See <head> in root.html.heex which applies the theme before page load.
  """
  def theme_toggle(assigns) do
    ~H"""
    <div class="card relative flex flex-row items-center border-2 border-base-300 bg-base-300 rounded-full">
      <div class="absolute w-1/3 h-full rounded-full border-1 border-base-200 bg-base-100 brightness-200 left-0 [[data-theme=light]_&]:left-1/3 [[data-theme=dark]_&]:left-2/3 [[data-theme-source=system]_&]:!left-0 transition-[left]" />

      <button
        class="flex p-2 cursor-pointer w-1/3"
        phx-click={JS.dispatch("phx:set-theme")}
        data-phx-theme="system"
      >
        <.icon name="hero-computer-desktop-micro" class="size-4 opacity-75 hover:opacity-100" />
      </button>

      <button
        class="flex p-2 cursor-pointer w-1/3"
        phx-click={JS.dispatch("phx:set-theme")}
        data-phx-theme="light"
      >
        <.icon name="hero-sun-micro" class="size-4 opacity-75 hover:opacity-100" />
      </button>

      <button
        class="flex p-2 cursor-pointer w-1/3"
        phx-click={JS.dispatch("phx:set-theme")}
        data-phx-theme="dark"
      >
        <.icon name="hero-moon-micro" class="size-4 opacity-75 hover:opacity-100" />
      </button>
    </div>
    """
  end
end
