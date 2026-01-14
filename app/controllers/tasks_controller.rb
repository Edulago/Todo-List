class TasksController < ApplicationController
  @@tasks = []
  before_action :load_tasks, only: [ :index, :create ]
  def index
  end

  def new
  end

  def create
    titulo = params[:titulo]
    descricao = params[:descricao]

    nova_tarefa = {
      id: @@tasks.size + 1,
      titulo: titulo,
      descricao: descricao
    }

    @@tasks << nova_tarefa

    redirect_to tasks_path
  end

  private

  def load_tasks
    @tasks = @@tasks
  end
end
