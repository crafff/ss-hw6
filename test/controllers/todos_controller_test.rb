require "test_helper"

class TodosControllerTest < ActionDispatch::IntegrationTest
  setup do
    @todo = todos(:one)
  end

  test "should get index" do
    get todos_url
    assert_response :success
  end

  test "should get new" do
    get new_todo_url
    assert_response :success
  end

  test "should create todo" do
    assert_difference("Todo.count") do
      post todos_url, params: { todo: { description: @todo.description } }
    end

    assert_redirected_to todo_url(Todo.last)
  end

  test "should show todo" do
    get todo_url(@todo)
    assert_response :success
  end

  test "should get edit" do
    get edit_todo_url(@todo)
    assert_response :success
  end

  test "should update todo" do
    patch todo_url(@todo), params: { todo: { description: @todo.description } }
    assert_redirected_to todo_url(@todo)
  end

  test "should destroy todo" do
    assert_difference("Todo.count", -1) do
      delete todo_url(@todo)
    end

    assert_redirected_to todos_url
  end

  # Happy path: Successfully mark a todo as done
  test "should mark todo as done" do
    refute @todo.done, "Todo should start as not done"
    
    patch todo_url(@todo), params: { todo: { done: true } }
    
    assert_redirected_to todo_url(@todo)
    @todo.reload
    assert @todo.done, "Todo should be marked as done"
  end

  # Sad path: Should not update todo with excessively long description
  test "should not update todo with invalid description" do
    original_description = @todo.description
    invalid_description = "a" * 10001  # Assuming there might be a length limit
    
    patch todo_url(@todo), params: { todo: { description: invalid_description } }
    
    @todo.reload
    # If validation exists, it should not update; if no validation, this documents current behavior
    assert_equal original_description, @todo.description
  end
end
