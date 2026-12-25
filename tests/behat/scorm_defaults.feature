@local @local_activitysetting
Feature: Testing SCORM_defaults in local_activitysetting

  @javascript
  Scenario: SCORM defaults are set correctly
    Given I log in as "admin"
    And I change window size to "large"
    When I navigate to "Reports > Report builder > Custom reports" in site administration
    And I click on "New report" "button"
    And I set the following fields in the "New report" "dialogue" to these values:
      | Name                  | SCORM default report |
      | Report source         | SCORM Settings       |
      | Include default setup | 1                    |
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
  Scenario: Existing SCORMs come up in the report
    Given the following "courses" exist:
      | fullname | shortname | category | format | numsections |
      | Course 1 | C1        | 0        | topics | 3           |
      | Course 2 | C2        | 0        | topics | 3           |
    And the following "activities" exist:
      | activity | name         | intro       | course | idnumber | section |
      | assign   | Test assign  | Assign desc | C1     | assign1  | 1       |
      | scorm    | Test scorm 1 | scorm desc  | C1     | scorm1   | 2       |
      | scorm    | Test scorm 2 | scorm desc  | C1     | scorm2   | 2       |
      | scorm    | Test scorm 3 | scorm desc  | C2     | scorm3   | 2       |
      | scorm    | Test scorm 4 | scorm desc  | C2     | scorm4   | 2       |
      | quiz     | Test quiz    | quiz desc   | C1     | quiz1    | 3       |
    And I log in as "admin"
    And I change window size to "large"
    When I navigate to "Reports > Report builder > Custom reports" in site administration
    And I click on "New report" "button"
    And I set the following fields in the "New report" "dialogue" to these values:
      | Name                  | SCORM default report |
      | Report source         | SCORM Settings       |
      | Include default setup | 1                    |
    And I click on "Save" "button" in the "New report" "dialogue"
    Then I should see "Course full name" in the "reportbuilder-table" "table"
    Then I should see "Course 1" in the "reportbuilder-table" "table"
    Then I should see "Course 2" in the "reportbuilder-table" "table"
    Then I should see "Name" in the "reportbuilder-table" "table"
    Then I should see "Test scorm 1" in the "reportbuilder-table" "table"
    Then I should see "Test scorm 2" in the "reportbuilder-table" "table"
    Then I should see "Test scorm 3" in the "reportbuilder-table" "table"
    Then I should see "Test scorm 4" in the "reportbuilder-table" "table"
    Then I should not see "Test assign" in the "reportbuilder-table" "table"
    Then I should not see "Test quiz" in the "reportbuilder-table" "table"
    Then I should see "Group mode" in the "reportbuilder-table" "table"
    Then I should see "No groups" in the "reportbuilder-table" "table"
    # Switch to the Preview view
    When I click on "Preview" "button"
    Then "Test scorm 1" row "Course full name" column of "reportbuilder-table" table should contain "Course 1"
    Then "Test scorm 2" row "Course full name" column of "reportbuilder-table" table should contain "Course 1"
    Then "Test scorm 3" row "Course full name" column of "reportbuilder-table" table should contain "Course 2"
    Then "Test scorm 4" row "Course full name" column of "reportbuilder-table" table should contain "Course 2"
