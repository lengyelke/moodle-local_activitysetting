@local @local_activitysetting
Feature: Testing quiz_defaults in local_activitysetting

  @javascript
  Scenario: Quiz defaults are set correctly
    Given I log in as "admin"
    And I change window size to "large"
    When I navigate to "Reports > Report builder > Custom reports" in site administration
    And I click on "New report" "button"
    And I set the following fields in the "New report" "dialogue" to these values:
      | Name                  | Quiz default report |
      | Report source         | Quiz Settings       |
      | Include default setup | 1                   |
    And I click on "Save" "button" in the "New report" "dialogue"
    And I should see "Course full name" in the "reportbuilder-table" "table"
    And I should see "Name" in the "reportbuilder-table" "table"
    And I should see "Group mode" in the "reportbuilder-table" "table"
    And I click on "Show/hide 'Conditions'" "button"
    Then I should see "Select category" in the "[data-region='settings-conditions']" "css_element"
    And I click on "Show/hide 'Filters'" "button"
    Then I should see "Course full name" in the "[data-region='settings-filters']" "css_element"
    Then I should see "Name" in the "[data-region='settings-filters']" "css_element"
    Then I should see "Group mode" in the "[data-region='settings-filters']" "css_element"
    And I click on "Show/hide 'Sorting'" "button"
    And "Disable initial sorting for column 'Name'" "checkbox" should exist in the "#settingssorting" "css_element"
    And "Enable initial sorting for column 'Course full name'" "checkbox" should exist in the "#settingssorting" "css_element"
    And "Enable initial sorting for column 'Group mode'" "checkbox" should exist in the "#settingssorting" "css_element"

  @javascript
  Scenario: Existing Quizzes come up in the report
    Given the following "courses" exist:
      | fullname | shortname | category | format | numsections |
      | Course 1 | C1        | 0        | topics | 3           |
      | Course 2 | C2        | 0        | topics | 3           |
    And the following "activities" exist:
      | activity | name        | intro       | course | idnumber | section |
      | assign   | Test assign | Assign desc | C1     | assign1  | 1       |
      | quiz     | Test quiz 1 | quiz desc   | C1     | quiz1    | 2       |
      | quiz     | Test quiz 2 | quiz desc   | C1     | quiz2    | 2       |
      | quiz     | Test quiz 3 | quiz desc   | C2     | quiz3    | 2       |
      | quiz     | Test quiz 4 | quiz desc   | C2     | quiz4    | 2       |
      | forum    | Test forum  | forum desc  | C1     | forum1   | 3       |
    And I log in as "admin"
    And I change window size to "large"
    When I navigate to "Reports > Report builder > Custom reports" in site administration
    And I click on "New report" "button"
    And I set the following fields in the "New report" "dialogue" to these values:
      | Name                  | Quiz default report |
      | Report source         | Quiz Settings       |
      | Include default setup | 1                   |
    And I click on "Save" "button" in the "New report" "dialogue"
    Then I should see "Course full name" in the "reportbuilder-table" "table"
    Then I should see "Course 1" in the "reportbuilder-table" "table"
    Then I should see "Course 2" in the "reportbuilder-table" "table"
    Then I should see "Name" in the "reportbuilder-table" "table"
    Then I should see "Test quiz 1" in the "reportbuilder-table" "table"
    Then I should see "Test quiz 2" in the "reportbuilder-table" "table"
    Then I should see "Test quiz 3" in the "reportbuilder-table" "table"
    Then I should see "Test quiz 4" in the "reportbuilder-table" "table"
    Then I should not see "Test assign" in the "reportbuilder-table" "table"
    Then I should not see "Test forum" in the "reportbuilder-table" "table"
    Then I should see "Group mode" in the "reportbuilder-table" "table"
    Then I should see "No groups" in the "reportbuilder-table" "table"
    # Switch to the Preview view
    When I click on "Preview" "button"
    Then "Test quiz 1" row "Course full name" column of "reportbuilder-table" table should contain "Course 1"
    Then "Test quiz 2" row "Course full name" column of "reportbuilder-table" table should contain "Course 1"
    Then "Test quiz 3" row "Course full name" column of "reportbuilder-table" table should contain "Course 2"
    Then "Test quiz 4" row "Course full name" column of "reportbuilder-table" table should contain "Course 2"
