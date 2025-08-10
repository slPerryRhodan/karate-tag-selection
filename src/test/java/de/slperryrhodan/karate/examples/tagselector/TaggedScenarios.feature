Feature: feature with tagged scenarios

  @first
  Scenario: first scenario
    * def first = 'first scenario'
    * karate.log('first: ', first)

  @second
  Scenario: second scenario
    * def second = 'second scenario'
    * karate.log('second: ', second)
