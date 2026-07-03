document.addEventListener("DOMContentLoaded", function () {
    const toggleBtn = document.getElementById("darkModeToggle");

    // Load saved preference
    const isDark = localStorage.getItem("darkMode") === "enabled";
    if (isDark) {
        document.body.classList.add("dark-mode");
    }

    toggleBtn.addEventListener("click", function () {
        document.body.classList.toggle("dark-mode");

        // Save preference
        if (document.body.classList.contains("dark-mode")) {
            localStorage.setItem("darkMode", "enabled");
        } else {
            localStorage.setItem("darkMode", "disabled");
        }
    });
});
