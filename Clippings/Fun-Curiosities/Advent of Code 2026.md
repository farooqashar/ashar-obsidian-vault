---
title: "Advent of Code 2026"
source: "https://adventofcode.com/?utm_source=hackernewsletter&utm_medium=email&utm_term=fav"
author:
published:
created: 2026-12-09
description:
tags:
  - "clippings"
  - "fun"
---
```
-    _||    -   __       - ///////  ///////// #       
      /__\       /__\   -   ///////  ///////// #@   1 **
.--_T |_n|  /\   |_n|      ///////  ///////// ###       
'o-OO\IIIII/__\IIIIIIIIIIIIIIIIIIIIIIIIIIIIIII/##
||_     *  |n_|      -     ////////// ____ ###H##       
/__\    |         -    -  ////////// /|XX|\ ##H##   2 **
|_n|     /\              //////////  |_[]_| #@H@#       
        /__\              -       ###@####@###H##
        |__|                - \IIIIIIIIIIIIIII\##       
                        - []  H  #######@###@###@   3 **
   -                   - [][] H [] #@#####  ..  .       
        -        -   H  []    H  .''''''...'  ''   1023:55:39
(function(){
var countdown = document.getElementById("calendar-countdown");
if (!countdown) return;
var server_eta = 86141;
var key = "2026-10-"+server_eta;
var now = Math.floor(new Date().getTime()/1000);
var target = server_eta + now;
if (sessionStorage) {
  // if you navigate away and hit the back button, this makes sure the countdown doesn't start from the wrong time
  var prev_target = sessionStorage.getItem("calendar-target");
  try { prev_target = JSON.parse(prev_target); } catch(e){}
  if (prev_target && typeof prev_target === 'object' && prev_target.key === key) {
    target = prev_target.target;
  } else {
    sessionStorage.setItem("calendar-target", JSON.stringify({key:key, target:target+1}));
  }
}

var interval = null;
function update_countdown() {
  var remaining = Math.ceil(target - new Date().getTime()/1000);
  if (remaining <= 0) {
    clearInterval(interval);
    interval = null;
    countdown.textContent = "";

    var a = document.createElement("a");
    a[String.fromCharCode(104,114,101,102)] = "/2026" + String.fromCharCode(47,100,97,121,47) + "10";
    a.className = "calendar-day10 calendar-day-new";
    var span = countdown.parentNode;
    while (span.firstChild) {
      a.appendChild(span.firstChild);
    }
    a.appendChild(document.createTextNode("   "));
    span.parentNode.insertBefore(a, span);
    span.parentNode.removeChild(span);
    countdown.parentNode.removeChild(countdown);
  } else {
    var hours = Math.floor(remaining/60/60);
    remaining -= hours * 60 * 60;
    var minutes = Math.floor(remaining/60);
    remaining -= minutes * 60;
    var seconds = remaining;
    countdown.textContent = (hours < 10 ? "0" : "") + hours + ":" + (minutes < 10 ? "0" : "") + minutes + ":" + (seconds < 10 ? "0" : "") + seconds;
  }
}
interval = setInterval(update_countdown,1000);
update_countdown();
})();

-  ____      -       H [][]   H  ====  ~    ~   ~       
  /____\  \IIIIIIIIII\ ... [] H .' ~     ~    ~     4 **
  |n_L-|  H  .'''..''.' - '.  H '..... ~ .''.  .'       
          H '.  -    -   -.'  /IIIII/ ''' .  ''     9 **
  /\  /\  H   ''. -  ...'' |\|\|\|| H  ___|_    /       
 /  \/  \ H   .' -.''   -  |_____n| H  \___/   /    5 **
/ [] \.'' H .'   .'  /~\      -     H   | |   / /       
 /\'.'/\  H '...' - /'  \  -     -  H   | |  /      8 **
/  \ /  \ /III/\III/  .' \IIIIIIIIII\   | | / / /       
 /\ /    \ /\/  \ / '   . \        -       /   /    6 **
/  \ /\   /  \   /.  '    .\   -       -  / / /         
    /  \ /    \. '  . ' x  .' .   -      /   /      7 **
```