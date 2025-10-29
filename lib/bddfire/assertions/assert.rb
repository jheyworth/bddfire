
Then(/^the page title is "(.*?)"$/) do |title|
  expect(page).to have_title(title)
end

Then(/^I see the element "(.*?)" with the text "(.*?)"$/) do |element, text|
  expect(page).to have_css(element, text: text)
end

Then(/^page contains "(.*?)"$/) do |element|
  expect(page).to have_css(element)
end

Then(/^I see element "(.*?)" "(.*?)" times$/) do |element, count|
  expect(page).to have_css(element, count: count)
end

Then(/^page contains the button "(.*?)"$/) do |button|
  expect(page).to have_button(button)
end

Then(/^page contains the field "(.*?)"$/) do |field|
  expect(page).to have_field(field)
end

Then(/^page contains the link "(.*?)"$/) do |link|
  expect(page).to have_link(link)
end

Then(/^page contains the table "(.*?)"$/) do |table|
  expect(page).to have_table(table)
end

Then(/^the element "(.*?)" is checked$/) do |element|
  expect(page).to have_checked_field(element)
end

Then(/^the element "(.*?)" is unchecked$/) do |element|
  expect(page).to have_unchecked_field(element)
end

Then(/^the page contains the following content "(.*?)"$/) do |content|
  expect(page).to have_content(content)
end
