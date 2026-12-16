@analytics
Feature: Progress Analytics and Badges API Tests

  Background:
    * url baseUrl
    * def progressEndpoint = '/api/v1/progress'

  @smoke
  Scenario: Get platform analytics overview and creator analytics reports
    Given path progressEndpoint, 'analytics', 'overview'
    When method get
    Then status 200
    And match response.success == true
    And match response.data != null

    Given path progressEndpoint, 'analytics', 'creator', 'reports'
    When method get
    Then status 200
    And match response.success == true
    And match response.data != null

    Given path progressEndpoint, 'analytics', 'creator', 'engagement'
    When method get
    Then status 200
    And match response.success == true
    And match response.data != null

  Scenario: Get badges for a student
    * def userId = Math.floor(Math.random() * 100000) + 30000

    Given path progressEndpoint, 'badges', 'user', userId
    When method get
    Then status 200
    And match response.success == true
    And match response.data == '#[]'
