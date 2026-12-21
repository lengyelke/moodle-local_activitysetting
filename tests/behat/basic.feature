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
  Scenario: Add a tag column from Assignment datasource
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

  @javascript
    Scenario: Add a tag column from Forum datasource
      Given I log in as "admin"
      And I change window size to "large"
      When I navigate to "Reports > Report builder > Custom reports" in site administration
      And I click on "New report" "button"
      And I set the following fields in the "New report" "dialogue" to these values:
        | Name                  | Forum tags report |
        | Report source         | Forum Settings |
        | Include default setup | 0                    |
      And I click on "Save" "button" in the "New report" "dialogue"
      And I set the field "Search" in the "[data-region=sidebar-menu]" "css_element" to "Tag name with badge"
      Then I should see "Tag name with badge" in the "[data-region=sidebar-menu]" "css_element"
      And I click on "Add column 'Tag name with badge'" "link"
      And I should see "Tag name with badge" in the "reportbuilder-table" "table"

  @javascript
    Scenario: Add a tag column from Quiz datasource
      Given I log in as "admin"
      And I change window size to "large"
      When I navigate to "Reports > Report builder > Custom reports" in site administration
      And I click on "New report" "button"
      And I set the following fields in the "New report" "dialogue" to these values:
        | Name                  | Quiz tags report |
        | Report source         | Quiz Settings |
        | Include default setup | 0                    |
      And I click on "Save" "button" in the "New report" "dialogue"
      And I set the field "Search" in the "[data-region=sidebar-menu]" "css_element" to "Tag name with link"
      Then I should see "Tag name with link" in the "[data-region=sidebar-menu]" "css_element"
      And I click on "Add column 'Tag name with link'" "link"
      And I should see "Tag name with link" in the "reportbuilder-table" "table"

  @javascript
    Scenario: Add a tag column from SCORM datasource
      Given I log in as "admin"
      And I change window size to "large"
      When I navigate to "Reports > Report builder > Custom reports" in site administration
      And I click on "New report" "button"
      And I set the following fields in the "New report" "dialogue" to these values:
        | Name                  | SCORM tags report |
        | Report source         | SCORM Settings |
        | Include default setup | 0                    |
      And I click on "Save" "button" in the "New report" "dialogue"
      And I set the field "Search" in the "[data-region=sidebar-menu]" "css_element" to "Tag description"
      Then I should see "Tag description" in the "[data-region=sidebar-menu]" "css_element"
      And I click on "Add column 'Tag description'" "link"
      And I should see "Tag description" in the "reportbuilder-table" "table"

  @javascript
    Scenario: Add the activity name with link column from Assignment Settings datasource
      Given I log in as "admin"
      And I change window size to "large"
      When I navigate to "Reports > Report builder > Custom reports" in site administration
      And I click on "New report" "button"
      And I set the following fields in the "New report" "dialogue" to these values:
        | Name                  | Assignment name with link |
        | Report source         | Assignment Settings |
        | Include default setup | 0                    |
      And I click on "Save" "button" in the "New report" "dialogue"
      And I set the field "Search" in the "[data-region=sidebar-menu]" "css_element" to "Assignment Name with Link"
      Then I should see "Assignment Name with Link" in the "[data-region=sidebar-menu]" "css_element"
      And I click on "Add column 'Assignment Name with Link'" "link"
      And I should see "Assignment Name with Link" in the "reportbuilder-table" "table"

  @javascript
    Scenario: Add the activity name with link column from Forum Settings datasource
      Given I log in as "admin"
      And I change window size to "large"
      When I navigate to "Reports > Report builder > Custom reports" in site administration
      And I click on "New report" "button"
      And I set the following fields in the "New report" "dialogue" to these values:
        | Name                  | Forum name with link |
        | Report source         | Forum Settings |
        | Include default setup | 0                    |
      And I click on "Save" "button" in the "New report" "dialogue"
      And I set the field "Search" in the "[data-region=sidebar-menu]" "css_element" to "Forum Name with Link"
      Then I should see "Forum Name with Link" in the "[data-region=sidebar-menu]" "css_element"
      And I click on "Add column 'Forum Name with Link'" "link"
      And I should see "Forum Name with Link" in the "reportbuilder-table" "table"

  @javascript
    Scenario: Add the activity name with link column from Quiz Settings datasource
      Given I log in as "admin"
      And I change window size to "large"
      When I navigate to "Reports > Report builder > Custom reports" in site administration
      And I click on "New report" "button"
      And I set the following fields in the "New report" "dialogue" to these values:
        | Name                  | Quiz name with link |
        | Report source         | Quiz Settings |
        | Include default setup | 0                    |
      And I click on "Save" "button" in the "New report" "dialogue"
      And I set the field "Search" in the "[data-region=sidebar-menu]" "css_element" to "Quiz Name with Link"
      Then I should see "Quiz Name with Link" in the "[data-region=sidebar-menu]" "css_element"
      And I click on "Add column 'Quiz Name with Link'" "link"
      And I should see "Quiz Name with Link" in the "reportbuilder-table" "table"

  @javascript
    Scenario: Add the activity name with link column from SCORM Settings datasource
      Given I log in as "admin"
      And I change window size to "large"
      When I navigate to "Reports > Report builder > Custom reports" in site administration
      And I click on "New report" "button"
      And I set the following fields in the "New report" "dialogue" to these values:
        | Name                  | SCORM name with link |
        | Report source         | SCORM Settings |
        | Include default setup | 0                    |
      And I click on "Save" "button" in the "New report" "dialogue"
      And I set the field "Search" in the "[data-region=sidebar-menu]" "css_element" to "SCORM Name with Link"
      Then I should see "SCORM Name with Link" in the "[data-region=sidebar-menu]" "css_element"
      And I click on "Add column 'SCORM Name with Link'" "link"
      And I should see "SCORM Name with Link" in the "reportbuilder-table" "table"

  @javascript
    Scenario: Add the Category path column and Course full name with link from Quiz Settings datasource
      Given I log in as "admin"
      And I change window size to "large"
      When I navigate to "Reports > Report builder > Custom reports" in site administration
      And I click on "New report" "button"
      And I set the following fields in the "New report" "dialogue" to these values:
        | Name                  | Quiz course category |
        | Report source         | Quiz Settings |
        | Include default setup | 0                    |
      And I click on "Save" "button" in the "New report" "dialogue"
      And I set the field "Search" in the "[data-region=sidebar-menu]" "css_element" to "Category path"
      Then I should see "Category path" in the "[data-region=sidebar-menu]" "css_element"
      And I click on "Category path'" "link"
      And I should see "Category path" in the "reportbuilder-table" "table"
      And I set the field "Search" in the "[data-region=sidebar-menu]" "css_element" to "Course full name with link"
      Then I should see "Course full name with link" in the "[data-region=sidebar-menu]" "css_element"
      And I click on "Course full name with link'" "link"
      And I should see "Course full name with link" in the "reportbuilder-table" "table"

  @javascript
    Scenario: Seeing all the columns using the Course Section Settings datasource with default
      Given I log in as "admin"
      And I change window size to "large"
      When I navigate to "Reports > Report builder > Custom reports" in site administration
      And I click on "New report" "button"
      And I set the following fields in the "New report" "dialogue" to these values:
        | Name                  | Course Section Settings default |
        | Report source         | Course Section Settings |
        | Include default setup | 1                    |
      And I click on "Save" "button" in the "New report" "dialogue"
      And I should see "Course full name" in the "reportbuilder-table" "table"
      And I should see "Section Name" in the "reportbuilder-table" "table"
      And I should see "Section Number" in the "reportbuilder-table" "table"
      And I should see "Visible" in the "reportbuilder-table" "table"
