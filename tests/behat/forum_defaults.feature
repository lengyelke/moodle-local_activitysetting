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

