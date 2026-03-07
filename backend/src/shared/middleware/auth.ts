import { auth } from 'express-oauth2-jwt-bearer';

// Authorization middleware. When used, the Access Token must
// exist and be verified against the Auth0 JSON Web Key Set.
export const validateToken = auth({
    audience: 'YOUR_API_IDENTIFIER', // We will need the Auth0 API Identifier
    issuerBaseURL: `https://dev-ks3ui5hc08n22ecd.us.auth0.com/`,
});
