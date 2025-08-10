Feature: calling feature with tagged examples

  Background:
    * json firstTaggedExample = karate.callSingle('classpath:de/slperryrhodan/karate/examples/tagselector/TaggedExamples.feature@first')
    * json secondTaggedExample = karate.callSingle('classpath:de/slperryrhodan/karate/examples/tagselector/TaggedExamples.feature@second')

  Scenario: run scenario with result of first tagged example
    * karate.log('firstTaggedExample: ', firstTaggedExample)
    * match firstTaggedExample contains deep {"exampleValue":"first example"}

  Scenario: run scenario with result of second tagged example
    * karate.log('secondTaggedExample: ', secondTaggedExample)
    * match secondTaggedExample contains deep {"exampleValue":"second example"}
