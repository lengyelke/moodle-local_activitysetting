@local @local_activitysetting
Feature: Testing assignment_defaults in local_activitysetting

  @javascript
  Scenario: Assignment defaults are set correctly
    Given I log in as "admin"
    And I change window size to "large"
    When I navigate to "Reports > Report builder > Custom reports" in site administration
    And I click on "New report" "button"
    And I set the following fields in the "New report" "dialogue" to these values:
      | Name                  | Assignment default report |
      | Report source         | Assignment Settings       |
      | Include default setup | 1                         |
    And I click on "Save" "button" in the "New report" "dialogue"
    And I should see "Course full name" in the "reportbuilder-table" "table"
    And I should see "Assignment name" in the "reportbuilder-table" "table"
    And I should see "Due date" in the "reportbuilder-table" "table"
    And I should see "Grade type" in the "reportbuilder-table" "table"
    And I should see "Grant attempts" in the "reportbuilder-table" "table"
    And I should see "Group mode" in the "reportbuilder-table" "table"
    And I click on "Show/hide 'Conditions'" "button"
    Then I should see "Select category" in the "[data-region='settings-conditions']" "css_element"
    And I click on "Show/hide 'Filters'" "button"
    Then I should see "Course full name" in the "[data-region='settings-filters']" "css_element"
    Then I should see "Assignment name" in the "[data-region='settings-filters']" "css_element"
    Then I should see "Due date" in the "[data-region='settings-filters']" "css_element"
    Then I should see "Grade type" in the "[data-region='settings-filters']" "css_element"
    Then I should see "Grant attempts" in the "[data-region='settings-filters']" "css_element"
    Then I should see "Group mode" in the "[data-region='settings-filters']" "css_element"
    And I click on "Show/hide 'Sorting'" "button"
    And "Disable initial sorting for column 'Assignment name'" "checkbox" should exist in the "#settingssorting" "css_element"
    And "Enable initial sorting for column 'Course full name'" "checkbox" should exist in the "#settingssorting" "css_element"
    And "Enable initial sorting for column 'Due date'" "checkbox" should exist in the "#settingssorting" "css_element"
    And "Enable initial sorting for column 'Grade type'" "checkbox" should exist in the "#settingssorting" "css_element"
    And "Enable initial sorting for column 'Grant attempts'" "checkbox" should exist in the "#settingssorting" "css_element"
    And "Enable initial sorting for column 'Group mode'" "checkbox" should exist in the "#settingssorting" "css_element"

  @javascript
  Scenario: Existing Assignments come up in the report with matching due date
    Given the following "courses" exist:
      | fullname | shortname | category | format | numsections |
      | Course 1 | C1        | 0        | topics | 3           |
      | Course 2 | C2        | 0        | topics | 3           |
    And the following "activities" exist:
      | activity | name          | intro       | course | idnumber | section |
      | assign   | Test assign 1 | Assign desc | C1     | assign1  | 1       |
      | assign   | Test assign 2 | Assign desc | C1     | assign1  | 1       |
      | assign   | Test assign 3 | Assign desc | C2     | assign1  | 1       |
      | forum    | Test forum    | Forum desc  | C1     | forum1   | 2       |
      | quiz     | Test quiz     | Quiz desc   | C1     | quiz1    | 3       |
    And the following "activity" exists:
      | activity | assign               |
      | course   | C2                   |
      | name     | Test assign 4        |
      | idnumber | assign4              |
      | duedate  | ##1 Jan 2040 08:00## |
    And I log in as "admin"
    And I change window size to "large"
    When I navigate to "Reports > Report builder > Custom reports" in site administration
    And I click on "New report" "button"
    And I set the following fields in the "New report" "dialogue" to these values:
      | Name                  | Assignment default report |
      | Report source         | Assignment Settings       |
      | Include default setup | 1                         |
    And I click on "Save" "button" in the "New report" "dialogue"
    Then I should see "Course full name" in the "reportbuilder-table" "table"
    Then I should see "Course 1" in the "reportbuilder-table" "table"
    Then I should see "Course 2" in the "reportbuilder-table" "table"
    Then I should see "Assignment name" in the "reportbuilder-table" "table"
    Then I should see "Test assign 1" in the "reportbuilder-table" "table"
    Then I should see "Test assign 2" in the "reportbuilder-table" "table"
    Then I should see "Test assign 3" in the "reportbuilder-table" "table"
    Then I should see "Test assign 4" in the "reportbuilder-table" "table"
    Then I should not see "Test forum" in the "reportbuilder-table" "table"
    Then I should not see "Test quiz" in the "reportbuilder-table" "table"
    Then I should see "Due date" in the "reportbuilder-table" "table"
    Then I should see "Grade type" in the "reportbuilder-table" "table"
    Then I should see "Point" in the "reportbuilder-table" "table"
    Then I should see "Grant attempts" in the "reportbuilder-table" "table"
    Then I should see "Automatically until pass" in the "reportbuilder-table" "table"
    Then I should see "Group mode" in the "reportbuilder-table" "table"
    Then I should see "No groups" in the "reportbuilder-table" "table"
    # Switch to the Preview view
    When I click on "Preview" "button"
    Then "Test assign 1" row "Course full name" column of "reportbuilder-table" table should contain "Course 1"
    Then "Test assign 2" row "Course full name" column of "reportbuilder-table" table should contain "Course 1"
    Then "Test assign 3" row "Course full name" column of "reportbuilder-table" table should contain "Course 2"
    Then "Test assign 4" row "Course full name" column of "reportbuilder-table" table should contain "Course 2"
    Then "Test assign 4" row "Due date" column of "reportbuilder-table" table should contain "##1 Jan 2040 08:00##%d %B %Y##"
