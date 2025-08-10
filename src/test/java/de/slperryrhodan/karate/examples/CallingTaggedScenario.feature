Feature: calling feature with tagged scenarios

  Background:
    * json firstTaggedScenario = karate.callSingle('classpath:de/slperryrhodan/karate/examples/tagselector/TaggedScenarios.feature@first')
    * json secondTaggedScenario = karate.callSingle('classpath:de/slperryrhodan/karate/examples/tagselector/TaggedScenarios.feature@second')

  Scenario: run scenario with result of first tagged scenario
    * karate.log('firstTaggedScenario: ', firstTaggedScenario)
    * match firstTaggedScenario contains deep {"first":"first scenario"}

  Scenario: run scenario with result of second tagged scenario
    * karate.log('secondTaggedScenario: ', secondTaggedScenario)
    * match secondTaggedScenario contains deep {"second":"second scenario"}
