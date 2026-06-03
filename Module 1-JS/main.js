

console.log("Welcome to the Community Portal");

window.onload = function () {
    alert("Page Loaded Successfully");
};



const eventName = "Kathakali Dance Event";
const eventDate = "15-June-2026";

let seats = 50;

console.log(`${eventName} on ${eventDate}`);
seats--;


function Event(name, category, seats, status) {

    this.name = name;
    this.category = category;
    this.seats = seats;
    this.status = status;
}

Event.prototype.checkAvailability = function () {

    return this.seats > 0;
};



let events = [

    new Event("Kathakali Dance Event", "Kathakali", 30, "upcoming"),

    new Event("Rangoli Competition", "Rangoli", 20, "upcoming"),

    new Event("Carnival", "Carnival", 0, "upcoming"),

    new Event("Food Fair", "Food", 10, "past")
];

events.push(
    new Event("Dance Show", "Music", 15, "upcoming")
);

const musicEvents = events.filter(function (event) {

    return event.category === "Music";
});

const titles = events.map(function (event) {

    return "Event : " + event.name;
});

console.log(titles);



function addEvent(name, category) {

    events.push(
        new Event(name, category, 20, "upcoming")
    );
}

function registerUser(user) {

    console.log(user + " Registered");
}

function filterEventsByCategory(category) {

    return events.filter(function (event) {

        return event.category === category;
    });
}

function filterEvents(callback) {

    return events.filter(callback);
}

const filtered = filterEvents(function (event) {

    return event.seats > 10;
});

function registrationCounter() {

    let total = 0;

    return function () {

        total++;

        return total;
    };
}

const musicCounter = registrationCounter();


const eventList =
document.querySelector("#eventList");

function displayEvents(data) {

    eventList.innerHTML = "";

    data.forEach(function (event) {

        if (
            event.status === "upcoming" &&
            event.seats > 0
        ) {

            let col =
            document.createElement("div");

            col.className = "col-md-4";

            col.innerHTML = `

                <div id="eventCard"
                    class="card p-3 mb-3">

                    <h5>${event.name}</h5>

                    <p>
                    Category :
                    ${event.category}
                    </p>

                    <p>
                    Seats :
                    ${event.seats}
                    </p>

                    <button
                    class="btn btn-success"
                    onclick="registerEvent('${event.name}')">

                    Register

                    </button>

                </div>

            `;

            eventList.appendChild(col);
        }
    });
}

displayEvents(events);



function registerEvent(name) {

    alert("Registered for " + name);
}

document
.getElementById("categoryFilter")
.onchange = function () {

    let value = this.value;

    if (value === "All") {

        displayEvents(events);

    } else {

        displayEvents(
            filterEventsByCategory(value)
        );
    }
};

document
.getElementById("searchBox")
.addEventListener("keydown", function () {

    let keyword =
    this.value.toLowerCase();

    let result =
    events.filter(function (event) {

        return event.name
            .toLowerCase()
            .includes(keyword);
    });

    displayEvents(result);
});



function loadEvents() {

    document
    .getElementById("loading")
    .style.display = "block";

    fetch(
    "https://jsonplaceholder.typicode.com/posts"
    )

    .then(function (response) {

        return response.json();
    })

    .then(function (data) {

        console.log(data);

        document
        .getElementById("loading")
        .style.display = "none";
    })

    .catch(function (error) {

        console.log(error);
    });
}

loadEvents();

async function fetchEvents() {

    try {

        let response =
        await fetch(
        "https://jsonplaceholder.typicode.com/posts"
        );

        let data =
        await response.json();

        console.log(data);

    } catch (error) {

        console.log(error);
    }
}



function greet(name = "Guest") {

    console.log("Hello " + name);
}

const sampleEvent = {

    title: "Music Festival",
    place: "Town Hall"
};

const { title, place } =
sampleEvent;

console.log(title, place);

const clonedEvents = [...events];



const form =
document.getElementById("regForm");

form.addEventListener(
"submit",
function (e) {

    e.preventDefault();

    console.log("Form Submitted");

    let name =
    form.elements["name"].value;

    let email =
    form.elements["email"].value;

    let event =
    form.elements["event"].value;

    if (name === "") {

        document
        .getElementById("nameError")
        .innerHTML =
        "Name Required";

        return;
    }

    submitRegistration({
        name,
        email,
        event
    });
});


function submitRegistration(userData) {

    console.log("Sending Data");

    debugger;

    setTimeout(function () {

        fetch(
        "https://jsonplaceholder.typicode.com/posts",
        {

            method: "POST",

            headers: {

                "Content-Type":
                "application/json"
            },

            body:
            JSON.stringify(userData)

        })

        .then(function (response) {

            return response.json();
        })

        .then(function (data) {

            console.log(data);

            document
            .getElementById("msg")
            .innerHTML =
            "Registration Successful";
        })

        .catch(function () {

            document
            .getElementById("msg")
            .innerHTML =
            "Registration Failed";
        });

    }, 2000);
}



console.log("Step 1");
console.log("Step 2");
console.log("Step 3");



$("#registerBtn").click(function () {

    console.log("jQuery Click Working");
});

$("#eventCard").fadeIn();

setTimeout(function () {

    $("#eventCard").fadeOut();

}, 3000);

