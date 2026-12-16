function fn() {
  var env = karate.env;
  karate.log('karate.env system property was:', env);

  if (!env) {
    env = 'local';
  }

  var config = {
    env: env,
    baseUrl: karate.properties['karate.baseUrl'] || 'http://localhost:8088'
  };

  if (env === 'dev') {
    config.baseUrl = karate.properties['karate.baseUrl'] || 'http://localhost:8088';
  } else if (env === 'qa') {
    config.baseUrl = karate.properties['karate.baseUrl'] || 'http://localhost:8088';
  }

  karate.configure('connectTimeout', 10000);
  karate.configure('readTimeout', 10000);
  karate.configure('headers', { 'Content-Type': 'application/json', 'Accept': 'application/json' });

  return config;
}
