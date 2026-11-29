(() => {
  window.addEventListener("DOMContentLoaded", () => {
    const userInput = document.querySelector("input[name='user']");
    const submitToLogin = document.getElementById("submit-to-login");

    const passwordVisibleIcon = document.getElementById("password-visible");
    const passwordHiddenIcon = document.getElementById("password-hidden");
    const passwordInput = document.querySelector("input[name='password']");

    let passwordVisible = false; // unnecessary?
    let seenEmailAt = false;



    userInput.addEventListener("input", e => {
      if (e.currentTarget.value.endsWith("@")) {
        if (seenEmailAt) {
          e.currentTarget.value = e.currentTarget.value.replace(/@$/g, "");
        } else {
          seenEmailAt = true;
        }
      }

      if (e.currentTarget.value.length === 0) seenEmailAt = false;
      
      e.currentTarget.value = e.currentTarget.value.replace(/[\s\u0000-\u001F\u007F\uFEFF/\\?#&=+\u0430\u0410\u24B6<>\[\]{}|]/g, "");
    });



    passwordInput.addEventListener("input", e => {
      if (e.currentTarget.value.length >= 1) {
        passwordVisibleIcon.classList.remove("hidden");

          passwordVisibleIcon.addEventListener("click", () => {
            passwordInput.setAttribute("type", "text");
            passwordVisibleIcon.classList.add("hidden");
            passwordHiddenIcon.classList.remove("hidden");
            passwordVisible = true;

            passwordHiddenIcon.addEventListener("click", () => {
              passwordInput.setAttribute("type", "password");
              passwordVisibleIcon.classList.remove("hidden");
              passwordHiddenIcon.classList.add("hidden");
              passwordVisible = false;
            }, {once: true});
          });
      } else {
        passwordVisibleIcon.classList.add("hidden");
      }

      if (e.currentTarget.value.length >= 8 && userInput.value.length >= 4) {
        submitToLogin.classList.add("cursor-pointer", "bg-black/90", "hover:bg-black");
      } else {
        submitToLogin.classList.remove("cursor-pointer", "bg-black/90", "hover:bg-black");
      }

      e.currentTarget.value = e.currentTarget.value.trim().replace(/[\u0000-\u001F\u007F\uFEFF]/g, "");
    });
  });
})();
