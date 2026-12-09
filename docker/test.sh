#!/bin/sh

# Run SMTP2Graph tests against the binary in the image. Mount the repository (with node_modules)
# as /data. Calls mocha directly, as the HKJF image does not contain npm.
exec node node_modules/mocha/bin/mocha.js "test/{01receive,99misc}/**/*.spec.ts" --serverFile=/bin/smtp2graph.js "$@"
