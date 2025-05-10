require "application_system_test_case"

class EstimateTypesTest < ApplicationSystemTestCase
  setup do
    @estimate_type = estimate_types(:one)
  end

  test "visiting the index" do
    visit estimate_types_url
    assert_selector "h1", text: "Estimate types"
  end

  test "should create estimate type" do
    visit estimate_types_url
    click_on "New estimate type"

    fill_in "Name", with: @estimate_type.name
    click_on "Create Estimate type"

    assert_text "Estimate type was successfully created"
    click_on "Back"
  end

  test "should update Estimate type" do
    visit estimate_type_url(@estimate_type)
    click_on "Edit this estimate type", match: :first

    fill_in "Name", with: @estimate_type.name
    click_on "Update Estimate type"

    assert_text "Estimate type was successfully updated"
    click_on "Back"
  end

  test "should destroy Estimate type" do
    visit estimate_type_url(@estimate_type)
    click_on "Destroy this estimate type", match: :first

    assert_text "Estimate type was successfully destroyed"
  end
end
