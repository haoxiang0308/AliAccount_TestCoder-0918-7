{application, simple_app,
 [{description, "A simple OTP application with supervision tree"},
  {vsn, "1.0.0"},
  {registered, [simple_sup]},
  {applications, [kernel, stdlib]},
  {mod, {simple_app, []}},
  {env, []}
 ]}.