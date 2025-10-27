function fn() {
  var env = karate.env; // obtiene el entorno actual (dev, qa, etc.)
  karate.log('karate.env system property was:', env);

  if (!env) {
    env = 'dev';
  }

  var config = {
    env: env,
    baseUrl: 'https://serverest.dev' // ✅ URL base para tus endpoints
  };

  if (env == 'dev') {
    config.baseUrl = 'https://serverest.dev';
  } else if (env == 'qa') {
    config.baseUrl = 'https://serverest.dev';
  }

  return config;
}
