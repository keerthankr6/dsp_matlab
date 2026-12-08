# MATLAB & Git Troubleshooting Notes

## 1. Git Push Connection Timeout (`Unable to communicate with server`)

* **Symptom:** Pushing changes from MATLAB fails with `Unable to communicate with server. The connection to the server may have timed out.`
* **Cause:** Default Git HTTP buffer size splits initial pushes into small chunks that drop on slower or filtered networks.
* **Fix:** Run the following command once in the MATLAB Command Window to increase the global HTTP post buffer to 500 MB:
  ```matlab
  !git config --global http.postBuffer 524288000

## 2. GitHub Authentication Rejected (Permission denied)

* **Symptom:** Permission to <user>/<repo>.git denied when pushing over HTTPS.

* **Cause:** GitHub no longer accepts standard account passwords for Git operations.

* **Fix:** Generate a Personal Access Token (classic) with the repo scope on GitHub, clear cached credentials in MATLAB (Manage Git Credentials), and use the token in place of your password.
