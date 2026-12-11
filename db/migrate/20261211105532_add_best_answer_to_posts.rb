class AddBestAnswerToPosts < ActiveRecord::Migration[8.1]
  def change
    add_reference :posts, :best_answer, null: true, foreign_key: { to_table: :solutions, on_delete: :nullify }
  end
end
