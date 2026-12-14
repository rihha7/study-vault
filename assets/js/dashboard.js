(() => {
  window.addEventListener("DOMContentLoaded", () => {
    if (window.location.pathname === "/dashboard") {
      const calendar = document.getElementById("calendar");
      const template = calendar.querySelector("#cell");

      const months = [
        "January", "February", "March", "April", "May", "June",
        "July", "August", "September", "October", "November", "December"
      ];
      const daysOfWeek = [
        "Monday", "Tuesday", "Wednesday", "Thursday", "Friday", "Saturday", "Sunday"
      ]

      const current = new Date();
      const [month, year] = [current.getMonth(), current.getFullYear()];
      const firstDay = new Date(year, month, 1).getDay();
      const totalMonthDays = new Date(year, month + 1, 0).getDate();

      /* set all #current-month occurrences */
      document.querySelectorAll("#current-month").forEach(el => el.textContent = months[current.getMonth() - 1]);

      /* set all #current-year occurrences */
      document.querySelectorAll("#current-year").forEach(el => el.textContent = year);

      /* set all #day-of-week occurrences */
      document.querySelectorAll("#day-of-week").forEach(el => {
        const dayOfWeek = current.getDay() || 7;
        el.textContent = daysOfWeek[dayOfWeek - 1];
      });

      /* set all #current-date occurrences */
      document.querySelectorAll("#current-date").forEach(el => el.textContent = current.getDate().toString().padStart(2, "0"));

      /* set all #username occurrences */


      /* --------------- MONTH CALENDAR --------------- */

      for (let i = 1; i <= totalMonthDays; i++) {
        const clone = template.content.cloneNode(true);
        const cell = clone.firstElementChild;
        cell.textContent = i;
        if (i === 1) cell.style.gridColumnStart = `${firstDay}`;

        if (i === current.getDate()) {
          cell.classList.remove("bg-neutral-300");
          cell.classList.add("bg-black", "border-black", "text-white");
        } else if ([3, 4, 6, 8, 9].includes(i)) {
          cell.classList.remove("bg-neutral-300", "border-black/40");
          cell.classList.add("bg-green-500/50", "border-black/60");
        }
        calendar.appendChild(clone);
      }


      /* --------------- HEATMAP -------------- */

      const yrIsLeap = y => y % 400 === 0 || (y % 4 === 0 && y % 100 !== 0);
      const daysInYear = yrIsLeap(year) ? 366 : 365;
      const heatMap = document.getElementById("heatmap");
      const heatMapWrapper = heatMap.parentElement;

      const heatMapCell = document.createElement("div");
      heatMapCell.classList.add("relative", "group", "size-2.75", "rounded-xs");

      heatMapCell.appendChild(document.createElement("span"));
      heatMapCell.querySelector("span").classList.add("font-poppins", "opacity-100", "absolute", "top-0", "left-1/2", "text-[0.65rem]", "text-black", "font-bold", "hidden", "group-hover:block", "whitespace-nowrap", "select-none", "z-100", "pt-0.5", "pb-px", "px-1.5", "rounded-xs");
      let heatMapColor = 390;

      const firstOfMonthCells = [];
      for (let i = 0; i < daysInYear; i++) {
        const date = new Date(year, 0, 1);
        date.setDate(date.getDate() + i);
        if (date.toDateString() === current.toDateString()) break;

        const clone = heatMapCell.cloneNode(true);

        const span = clone.querySelector("span");

        span.textContent = date.toLocaleDateString('en-GB', {
          weekday: 'short',
          day: 'numeric',
          month: 'short',
        }) + `: 0`; 

        if ((i + 1) % 7 === 0) span.style.marginTop = "-7px";

        if (i % 5 === 0) { // if (completed)
          if (i % 4 === 0) heatMapOpacity = 0.5;
          else if (i % 3 === 0) heatMapOpacity = 0.8;
          else heatMapOpacity = 1;
          clone.style.backgroundColor =`rgb(77, 245, 126, ${heatMapOpacity})`;
          span.style.backgroundColor = "#4df57e";

        } else {
          clone.style.backgroundColor = "#FFFFFF20";
          span.style.backgroundColor = "#acacac";
        }

        heatMap.appendChild(clone);

        if (date.getDate() === 1) {
          heatMapColor -= 40;
          firstOfMonthCells.push({ el: clone, date });
        }
      }



      const gridRectLeft = heatMap.getBoundingClientRect().left;
      for (const { el, date } of firstOfMonthCells) {
        const left = el.getBoundingClientRect().left - gridRectLeft;

        const monthHeader = document.createElement("div");
        monthHeader.classList.add("absolute", "top-0", "left-0", "z-100", "text-[0.7rem]", "border-red-300", "text-white");
        monthHeader.style.marginLeft = `${left}px`;
        monthHeader.textContent = date.toLocaleString('en', { month: 'short' });
        heatMap.appendChild(monthHeader);
      }

      heatMap.scrollLeft = heatMap.scrollWidth;
    }
  });
})();
