function config() {
  karate.configure('logPrettyRequest', true);
  karate.configure('logPrettyResponse', true);
  karate.configure('callSingleCache', {minutes: 10});

  var config = {}
  config.firstScenario = karate.callSingle('classpath:de/slperryrhodan/karate/examples/tagselector/TaggedScenarios.feature@first');
  config.secondScenario = karate.callSingle('classpath:de/slperryrhodan/karate/examples/tagselector/TaggedScenarios.feature@second');

  config.firstExample = karate.callSingle('classpath:de/slperryrhodan/karate/examples/tagselector/TaggedExamples.feature@first');
  config.secondExample = karate.callSingle('classpath:de/slperryrhodan/karate/examples/tagselector/TaggedExamples.feature@second');

  karate.log('config was:', config);

  return config;
}