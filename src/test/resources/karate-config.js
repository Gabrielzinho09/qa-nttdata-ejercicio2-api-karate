function fn() {
  var env = karate.env;
  karate.log('karate.env system property was:', env);
  if (!env) {
    env = 'dev';
  }
  var config = {
    env: env
  };
  //Base URL GLOBAL
  config.baseUrl = 'https://petstore.swagger.io/v2';
  //RANDOM ID GLOBAL
  config.idAleatorio = function () { return Math.floor(Math.random() * 900000) + 100000; };
  //MASCOTA BASE
  config.mascotaBase = function () {
    return {
      category: { id: 1, name: 'gatos' },
      photoUrls: ['https://images.unsplash.com/photo-1543852786-1cf6624b9987?q=80&w=387&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D'],
      tags: [{ id: 1, name: 'nuevo' }]
    };
  };
  //HEADERS ACCEPT
  karate.configure('headers',
    {
      'Content-Type':
        'application/json',
      Accept: 'application/json'
    });
  if (env == 'dev') {

  } else if (env == 'e2e') {
  }
  return config;
}
