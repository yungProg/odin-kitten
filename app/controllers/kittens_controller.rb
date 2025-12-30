class KittensController < ApplicationController
  before_action :set_kitten, only: %i[ edit show update destroy ]
  def index
    @kittens = Kitten.all

    respond_to do |format|
      format.html
      format.json { render json: @kittens }
    end
  end

  def show
    respond_to do |format|
      format.html
      format.json { render json: @kitten }
    end
  end

  def new
    @kitten = Kitten.new
  end

  def edit
  end

  def create
    @kitten = Kitten.new(kitten_params)

    if @kitten.save
      flash[:notice] = "Kitten successfully added"
      redirect_to @kitten
    else
      flash.now[:error] = "Error creating kitten. Try again"
      render :new, status: :unprocessable_entity
    end
  end

  def update
    if @kitten.update(kitten_params)
      flash[:notice] = "Kitten successfully updated"
      redirect_to @kitten
    else
      flash.now[:error] = "Error editing kitten. Try again"
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @kitten.destroy
    redirect_to root_path
  end


  private

  def kitten_params
    params.expect(kitten: [ :name, :cuteness, :softness, :age ])
  end

  def set_kitten
    @kitten = Kitten.find(params[:id])
  end
end
