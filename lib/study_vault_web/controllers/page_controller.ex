defmodule StudyVaultWeb.PageController do
  use StudyVaultWeb, :controller

  def home(conn, _params) do
    render(conn, :home)
  end

  def dashboard(conn, _params) do
    render(conn, :dashboard)
  end
end
