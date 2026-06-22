let state=0;

let countdown=10;

let pedestrianFlag=false;

let emergencyFlag=false;

function log(text){

document
.getElementById("log")
.innerHTML+=
"<p>"+text+"</p>";

}

function update(){

document
.getElementById("count")
.innerHTML=
countdown;

countdown--;

if(emergencyFlag){

state=0;

log("🚑 Emergency Priority");

emergencyFlag=false;

}

if(countdown<0){

state++;

countdown=10;

}

if(state>3)
state=0;

let ns=
document.getElementById("ns");

let ew=
document.getElementById("ew");

let label=
document.getElementById("state");

label.innerHTML=
"STATE S"+state;

if(state===0){

ns.className=
"light green";

ew.className=
"light red";

log("🟢 NS Green");

}

if(state===1){

ns.className=
"light yellow";

ew.className=
"light red";

log("🟡 NS Yellow");

}

if(state===2){

ns.className=
"light red";

ew.className=
"light green";

log("🟢 EW Green");

}

if(state===3){

ns.className=
"light red";

ew.className=
"light yellow";

log("🟡 EW Yellow");

}

}

setInterval(
update,
1000
);

function pedestrian(){

pedestrianFlag=true;

log(
"🚶 Pedestrian Requested"
);

}

function emergency(){

emergencyFlag=true;

}