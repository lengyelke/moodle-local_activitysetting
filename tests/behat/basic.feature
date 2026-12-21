@local @local_activitysetting
Feature: Basic tests for Activity Setting Report

  @javascript
  Scenario: Plugin local_activitysetting appears in the list of installed additional plugins
    Given I log in as "admin"
    When I navigate to "Plugins > Plugins overview" in site administration
    And I follow "Additional plugins"
    Then I should see "Activity Setting Report"
    And I should see "local_activitysetting"

  @javascript
  Scenario: Create a report from the Gradebook Category Settings datasource
    Given I log in as "admin"
    And I change window size to "large"
    When I navigate to "Reports > Report builder > Custom reports" in site administration
    And I click on "New report" "button"
    And I set the following fields in the "New report" "dialogue" to these values:
      | Name                  | Gradebook category report |
      | Report source         | Gradebook Category Settings |
      | Include default setup | 1                           |
    And I click on "Save" "button" in the "New report" "dialogue"
    Then I should see "Gradebook category report"
    And I should see "Category Name" in the "reportbuilder-table" "table"
    And I should see "Gradebook Category Depth" in the "reportbuilder-table" "table"
    And I should see "Gradebook Category Path" in the "reportbuilder-table" "table"

  @javascript
  Scenario: Add Activity Plugin Type from the Course Module Settings entity
    Given I log in as "admin"
    And I change window size to "large"
    When I navigate to "Reports > Report builder > Custom reports" in site administration
    And I click on "New report" "button"
    And I set the following fields in the "New report" "dialogue" to these values:
      | Name                  | Course module report |
      | Report source         | Course Module Settings |
      | Include default setup | 0                      |
    And I click on "Save" "button" in the "New report" "dialogue"
    And I set the field "Search" in the "[data-region=sidebar-menu]" "css_element" to "Activity Plugin Type"
    Then I should see "Activity Plugin Type" in the "[data-region=sidebar-menu]" "css_element"
    And I click on "Add column 'Activity Plugin Type'" "link"
    And I should see "Activity Plugin Type" in the "reportbuilder-table" "table"

  @javascript
  Scenario: Add a tag column from an activity datasource
    Given I log in as "admin"
    And I change window size to "large"
    When I navigate to "Reports > Report builder > Custom reports" in site administration
    And I click on "New report" "button"
    And I set the following fields in the "New report" "dialogue" to these values:
      | Name                  | Assignment tags report |
      | Report source         | Assignment Settings |
      | Include default setup | 0                    |
    And I click on "Save" "button" in the "New report" "dialogue"
    And I set the field "Search" in the "[data-region=sidebar-menu]" "css_element" to "Tag name with badge"
    Then I should see "Tag name with badge" in the "[data-region=sidebar-menu]" "css_element"
    And I click on "Add column 'Tag name with badge'" "link"
    And I should see "Tag name with badge" in the "reportbuilder-table" "table"
