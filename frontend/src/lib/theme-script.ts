/** Runs before the first paint, so dark mode does not flash white. */
export const themeScript = `try{if(localStorage.getItem("darkMode")==="true")document.documentElement.classList.add("dark")}catch{}`;
