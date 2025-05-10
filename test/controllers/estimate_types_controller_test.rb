require "test_helper"

class EstimateTypesControllerTest < ActionDispatch::IntegrationTest
  setup do
    @estimate_type = estimate_types(:one)
  end

  test "should get index" do
    get estimate_types_url
    assert_response :success
  end

  test "should get new" do
    get new_estimate_type_url
    assert_response :success
  end

  test "should create estimate_type" do
    assert_difference("EstimateType.count") do
      post estimate_types_url, params: { estimate_type: { name: @estimate_type.name } }
    end

    assert_redirected_to estimate_type_url(EstimateType.last)
  end

  test "should show estimate_type" do
    get estimate_type_url(@estimate_type)
    assert_response :success
  end

  test "should get edit" do
    get edit_estimate_type_url(@estimate_type)
    assert_response :success
  end

  test "should update estimate_type" do
    patch estimate_type_url(@estimate_type), params: { estimate_type: { name: @estimate_type.name } }
    assert_redirected_to estimate_type_url(@estimate_type)
  end

  test "should destroy estimate_type" do
    assert_difference("EstimateType.count", -1) do
      delete estimate_type_url(@estimate_type)
    end

    assert_redirected_to estimate_types_url
  end
end
