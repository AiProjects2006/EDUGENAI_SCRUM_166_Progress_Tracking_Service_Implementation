@progress
Feature: Progress Tracking API Tests

  Background:
    * url baseUrl
    * def progressEndpoint = '/api/v1/progress'

  @smoke
  Scenario: Record practice activity and retrieve student progress summary
    * def userId = Math.floor(Math.random() * 100000) + 10000
    * def payload = read('classpath:testdata/practice-activity-request.json')
    * set payload.userId = userId

    Given path progressEndpoint, 'record'
    And request payload
    When method post
    Then status 200
    And match response.success == true

    Given path progressEndpoint, 'summary', 'user', userId
    When method get
    Then status 200
    And match response.success == true
    And match response.data != null

    Given path progressEndpoint, 'activities', 'user', userId
    When method get
    Then status 200
    And match response.success == true
    And match response.data == '#[]'

  Scenario: Record quest level complete and retrieve module and course progress
    * def userId = Math.floor(Math.random() * 100000) + 20000
    * def payload = read('classpath:testdata/level-complete-request.json')
    * set payload.userId = userId

    Given path progressEndpoint, 'activity-map', 'level-complete'
    And request payload
    When method post
    Then status 200
    And match response.success == true

    Given path progressEndpoint, 'modules', payload.moduleId, 'user', userId
    When method get
    Then status 200
    And match response.success == true
    And match response.data != null

    Given path progressEndpoint, 'courses', payload.courseId, 'user', userId
    When method get
    Then status 200
    And match response.success == true
    And match response.data != null
