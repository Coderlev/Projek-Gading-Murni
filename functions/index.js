/**
 * Import function triggers from their respective submodules.
 */

const {setGlobalOptions} = require("firebase-functions");
const {onCall} = require("firebase-functions/v2/https");
const admin = require("firebase-admin");

// Initialize Firebase Admin SDK
admin.initializeApp();

// Optional: Limit max instances to control costs
setGlobalOptions({maxInstances: 10});

/**
 * addAdminRole – Assign admin privileges to a user by email
 * Only existing admins can run this function.
 */
exports.addAdminRole = onCall(async (request) => {
  const context = request.context;
  const data = request.data;

  // Must be logged in
  if (!context.auth) {
    return {error: "You must be logged in to call this function."};
  }

  // Must already be an admin
  if (!context.auth.token.admin) {
    return {error: "Only admins can assign admin roles."};
  }

  const email = data.email;

  try {
    // Fetch user by email
    const user = await admin.auth().getUserByEmail(email);

    // Set custom claim admin: true
    await admin.auth().setCustomUserClaims(user.uid, {admin: true});

    return {
      message: `${email} is now an admin.`,
    };
  } catch (error) {
    return {error: error.message};
  }
});
