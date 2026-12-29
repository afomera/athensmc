require "application_system_test_case"

class ForumThreadsTest < ApplicationSystemTestCase
  test "an admin can post, reply to, sticky and delete a thread" do
    category = ForumCategory.create!(name: "General chat")
    sign_in_through_form users(:admin)
    assert_text "Signed in successfully."

    visit new_forum_thread_url
    select category.name, from: "forum_thread_forum_category_id"
    fill_in "forum_thread_subject", with: "Hello from the test suite"
    write_in_editor "First post body"
    click_on "Create Forum Thread"
    assert_text "Your thread has been posted."
    assert_text "First post body"

    write_in_editor "A reply"
    click_on "Add your comment"
    assert_text "Successfully created your post"
    assert_selector ".forum_post", text: "A reply"

    thread = ForumThread.find_by!(subject: "Hello from the test suite")
    find("a[href='#{sticky_forum_thread_path(thread)}']").click
    assert_text "has been stickied!"

    accept_confirm { find("a[data-turbo-method=delete][href='#{forum_thread_path(thread)}']").click }
    assert_text "The forum thread has been deleted."
  end

  private

  def write_in_editor(text)
    assert_selector "trix-toolbar" # Trix adds this once the editor is ready
    find("trix-editor").click.send_keys(text)
    assert_field type: "hidden", with: "<div>#{text}</div>"
  end
end
