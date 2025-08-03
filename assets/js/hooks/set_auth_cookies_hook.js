export default function SetAuthCookiesHook() {
  return {
    mounted() {
      this.handleEvent("set_auth_cookie", ({ token, max_age }) => {
        // Customize cookie attributes as needed
        document.cookie = `guardian_default_token=${token}; max-age=${max_age}; path=/; Secure; SameSite=Strict`;
      });
    },
  };
}
