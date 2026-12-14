defmodule StudyVaultWeb.DashboardComponents do
  use Phoenix.Component
  import StudyVaultWeb.IconComponents, only: [shield_warn_icon: 1, bolt_icon: 1]

  def dashboard_header(assigns) do
    ~H"""
    <div class="flex items-center justify-between mx-6 mt-6">
      <h1 class="text-[1.4rem] font-poppins">Good morning, <span id="username">user</span>!</h1>
      <button id="add-subject-btn" class="select-none cursor-pointer border-[1.5px] border-black py-1 px-5 mt-0.5 rounded-full font-poppins hover:bg-black hover:text-white ease-hover">+ add a new subject</button>
    </div>
    """
  end


  attr :text, :string, default: "error"

  def link1(assigns) do
    ~H"""
    <button class="bg-black text-white rounded-xs pr-2 pl-1.5 pt-px pb-[0.5px] cursor-pointer hover:bg-white/40 hover:text-black border-[1.5px] border-black ease-hover"><%= @text %></button>
    """
  end


  attr :text, :string, default: "error"
  attr :flashcards, :boolean, default: false

  def link2(assigns) do
    ~H"""
    <button class={"select-none cursor-pointer font-medium bg-black border-[1.5px] border-black text-white pr-2 pl-1.75 py-0.5 rounded-xs ease-hover #{@flashcards and "hover:bg-green-200" || "hover:bg-neutral-200"} hover:text-black hover:[-webkit-text-stroke:0.3px_black]"}><%= @text %></button>
    """
  end

  attr :type, :string, default: "error"
  attr :oldest, :boolean, default: false
  attr :review, :boolean, default: false
  attr :date, :string, default: "error"

  def quick_flashcard_revision_link(assigns) do
    ~H"""
    <button id={@type} class={"hover:bg-black hover:text-white ease-hover cursor-pointer py-1 pr-2.5 pl-2 rounded-sm #{@oldest and "bg-red-200" || "bg-yellow-200"} relative group"}>
      <span class="flex gap-x-1.25 items-center">
        <%= cond do %>
          <% @oldest -> %> <.shield_warn_icon />
          <% true -> %> <.bolt_icon />
        <% end %>
        <%= @review and "review" || "study" %>
      </span>
      <span class="hidden cursor-default group-hover:block tooltip absolute top-full mt-0.5 left-1/2 -translate-x-1/2 whitespace-nowrap text-[0.57rem]/3 font-jetbrains text-white bg-black/80 before:select-none before:absolute before:w-21 before:h-1 before:left-1/2 before:-translate-x-1/2 before:-mt-1 px-1 py-0.5 rounded-xs"><%= @review and "studied" || "created" %>: <%= @date %></span>
    </button>
    """
  end


  def subjects_examples(assigns) do
    ~H"""
    <div class="min-w-85 grow flex flex-col justify-between pt-2 pb-1 pl-3 pr-1.5 rounded-xs bg-purple-200">
      <p class="font-bold text-sm">Mathematics</p>
      <div class="flex items-center justify-between text-[0.7rem] mt-0">
        <span id="total-flashcards" class="opacity-50">Total: 30/100</span>
        <.link1 text="> revise" />
      </div>
    </div>

    <div class="min-w-85 grow flex flex-col justify-between pt-2 pb-1 pl-3 pr-1.5 rounded-xs bg-blue-200/60">
      <p class="font-bold text-sm">Programming</p>
      <div class="flex justify-between text-[0.7rem] mt-0 items-center">
        <span id="total-flashcards" class="opacity-50">Total: 1/49</span>
        <.link1 text="> revise" />
      </div>
    </div>

    <div class="min-w-85 grow flex flex-col justify-between pt-2 pb-1 pl-3 pr-1.5 rounded-xs bg-green-200/60">
      <p class="font-bold text-sm">German</p>
      <div class="flex items-center justify-between text-[0.7rem] mt-0">
        <span id="total-flashcards" class="opacity-50">Total: 4/90</span>
        <.link1 text="> revise" />
      </div>
    </div>
    """
  end

end
