// Entry point for the build script in your package.json
import "@hotwired/turbo-rails"
import "./controllers"
import "preline"

// Initialize Preline on Turbo navigation
document.addEventListener("turbo:load", () => {
  if (window.HSStaticMethods) {
    window.HSStaticMethods.autoInit();
  }
});

document.addEventListener("turbo:render", () => {
  if (window.HSStaticMethods) {
    window.HSStaticMethods.autoInit();
  }
});
