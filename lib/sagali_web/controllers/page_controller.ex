defmodule SagaliWeb.PageController do
  use SagaliWeb, :controller

  def home(conn, _params) do
    render(conn, :home)
  end
end
