@local @local_activitysetting
Feature: Testing forum_defaults in local_activitysetting

  @javascript
  Scenario: Forum defaults are set correctly
    Given I log in as "admin"
    And I change window size to "large"
    When I navigate to "Reports > Report builder > Custom reports" in site administration
    And I click on "New report" "button"
    And I set the following fields in the "New report" "dialogue" to these values:
      | Name                  | Forum default report |
      | Report source         | Forum Settings       |
      | Include default setup | 1                    |
    And I click on "Save" "button" in the "New report" "dialogue"
    And I should see "Course full name" in the "reportbuilder-table" "table"
    And I should see "Forum name" in the "reportbuilder-table" "table"
    And I should see "Group mode" in the "reportbuilder-table" "table"
    And I click on "Show/hide 'Conditions'" "button"
    Then I should see "Select category" in the "[data-region='settings-conditions']" "css_element"
    And I click on "Show/hide 'Filters'" "button"
    Then I should see "Course full name" in the "[data-region='settings-filters']" "css_element"
    Then I should see "Forum name" in the "[data-region='settings-filters']" "css_element"
    Then I should see "Group mode" in the "[data-region='settings-filters']" "css_element"
    And I click on "Show/hide 'Sorting'" "button"
    And "Disable initial sorting for column 'Forum name'" "checkbox" should exist in the "#settingssorting" "css_element"
    And "Enable initial sorting for column 'Course full name'" "checkbox" should exist in the "#settingssorting" "css_element"
    And "Enable initial sorting for column 'Group mode'" "checkbox" should exist in the "#settingssorting" "css_element"

  @javascript
  Scenario: Existing Forums come up in the report
    Given the following "courses" exist:
      | fullname | shortname | category | format | numsections |
      | Course 1 | C1        | 0        | topics | 3           |
      | Course 2 | C2        | 0        | topics | 3           |
    And the following "activities" exist:
      | activity | name         | intro       | course | idnumber | section |
      | assign   | Test assign  | Assign desc | C1     | assign1  | 1       |
      | forum    | Test forum 1 | Forum desc  | C1     | forum1   | 2       |
      | forum    | Test forum 2 | Forum desc  | C1     | forum2   | 2       |
      | forum    | Test forum 3 | Forum desc  | C2     | forum3   | 2       |
      | forum    | Test forum 4 | Forum desc  | C2     | forum4   | 2       |
      | quiz     | Test quiz    | Quiz desc   | C1     | quiz1    | 3       |
    And I log in as "admin"
    And I change window size to "large"
    When I navigate to "Reports > Report builder > Custom reports" in site administration
    And I click on "New report" "button"
    And I set the following fields in the "New report" "dialogue" to these values:
      | Name                  | Forum default report |
      | Report source         | Forum Settings       |
      | Include default setup | 1                    |
    And I click on "Save" "button" in the "New report" "dialogue"
    Then I should see "Course full name" in the "reportbuilder-table" "table"
    Then I should see "Course 1" in the "reportbuilder-table" "table"
    Then I should see "Course 2" in the "reportbuilder-table" "table"
    Then I should see "Forum name" in the "reportbuilder-table" "table"
    Then I should see "Test forum 1" in the "reportbuilder-table" "table"
    Then I should see "Test forum 2" in the "reportbuilder-table" "table"
    Then I should see "Test forum 3" in the "reportbuilder-table" "table"
    Then I should see "Test forum 4" in the "reportbuilder-table" "table"
    Then I should not see "Test assign" in the "reportbuilder-table" "table"
    Then I should not see "Test quiz" in the "reportbuilder-table" "table"
    Then I should see "Group mode" in the "reportbuilder-table" "table"
    Then I should see "No groups" in the "reportbuilder-table" "table"
    # Switch to the Preview view
    When I click on "Preview" "button"
    Then "Test forum 1" row "Course full name" column of "reportbuilder-table" table should contain "Course 1"
    Then "Test forum 2" row "Course full name" column of "reportbuilder-table" table should contain "Course 1"
    Then "Test forum 3" row "Course full name" column of "reportbuilder-table" table should contain "Course 2"
    Then "Test forum 4" row "Course full name" column of "reportbuilder-table" table should contain "Course 2"
