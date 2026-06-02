var selected = null;
var diffX = 0;
var diffY = 0;

function grabber(event) {
    selected = event.target;

    diffX = event.clientX - selected.offsetLeft;
    diffY = event.clientY - selected.offsetTop;

    document.onmousemove = mover;
    document.onmouseup = dropper;
}

function mover(event) {
    if (selected != null) {
        selected.style.left = (event.clientX - diffX) + "px";
        selected.style.top  = (event.clientY - diffY) + "px";
    }
}

function dropper() {
    document.onmousemove = null;
    document.onmouseup = null;
    selected = null;
}
