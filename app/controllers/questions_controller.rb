class QuestionsController < ApplicationController
  def ask
  end

  def answer
    @answer = params[:answer]

    if params[:answer]
      if params[:answer].to_s == "I am going to work right now!"
        @coach_answer = "Great!"
      elsif params[:answer].to_s.include?("?")
        @coach_answer = "Silly question, get dressed and go to work!"
      else
        @coach_answer = "I don't care, get dressed and go to work!"
      end
    end
  end
end
