import Toybox.Graphics;
import Toybox.WatchUi;

import Toybox.System;
import Toybox.Time.Gregorian;
import Toybox.Time;
import Toybox.Math;

var weekCounter = 1;
var plus25, plus1, plus2; 
var isOcti = false;

var marker = false;
var jTime, lTime;
var sunStart = 0;

class ChallengeCounterView extends WatchUi.View {

    function initialize() {
        View.initialize();
        isOcti = System has :SCREEN_SHAPE_SEMI_OCTAGON && System.getDeviceSettings().screenShape == System.SCREEN_SHAPE_SEMI_OCTAGON;

        //Get the Date
        jTime = Gregorian.info(Time.now(), Time.FORMAT_SHORT);
        lTime = System.getClockTime();

        //lTime.timeZoneOffset % 3600
        var calcHour = (lTime.timeZoneOffset / 3600).toNumber(); //hour with no secs
        if (calcHour <= 0) {
            calcHour = 24 + calcHour; 
        }

                
        if (marker == false) {
            var j = 0;
            do {
                j = j + 1;
                var options = {
                    :year => jTime.year,
                    :month => 1,
                    :day => j,
                    :hour => calcHour        //Gregorian runs off UTC so this puts me mid morning in the US
                };

                var dateSun = Gregorian.moment(options);
                var firstSun = Gregorian.info(dateSun, Time.FORMAT_SHORT);

                if (firstSun.day_of_week == 1) {
                    sunStart = j;
                    marker = true;
                }
            } while (marker == false);
        }
    }

    // Load your resources here
    function onLayout(dc) {
        dc.setColor(Graphics.COLOR_WHITE, Graphics.COLOR_BLACK);
    }

    // Update the view
    function onUpdate(dc as Dc) as Void {

        var jDayCount = 0;

        //Figure Julian Day (YY followed by what number of the year it is (1-365))
        //Inspiration provided by MESURF88
        var nonLeapYear = [31,28,31,30,31,30,31,31,30,31,30,31];
        var leapYear= [31,29,31,30,31,30,31,31,30,31,30,31];
        var plus2Min, plus2Sec;


        if (jTime.year % 4 == 0) {      //day count for leap year
            var i;
            for (i =0; i < (jTime.month - 1); i++ ) {
                jDayCount = jDayCount + leapYear[i];
            }
            jDayCount = jDayCount + jTime.day;
        } else {                                        //julian day count for non leap year
            var i;
            for (i =0; i < (jTime.month - 1); i++ ) {
                jDayCount = jDayCount + nonLeapYear[i];
            }
            jDayCount = jDayCount + jTime.day;
        }

        //correct for starting week on Sunday
        jDayCount = jDayCount - sunStart;

        weekCounter = (jDayCount / 7).toNumber() + 1;
        plus25 = 25 + weekCounter;              //start at 25 and add 1 per week every Sunday
        plus1 = weekCounter + 1;                //start at 1 and add 1 per week
        var plus2T = (4 * weekCounter) + 4;     //start at 4 and add 4 seconds per week

        //change plus2 to minutes and seconds
        if (plus2T < 60) {
            //format plus2   
            plus2 = Lang.format("$1$:$2$", ["00", plus2T]);
        } else {
            plus2Sec = plus2T % 60;
            plus2Min = (plus2T - plus2Sec) / 60;
            //format plus2
            plus2 = Lang.format("$1$:$2$", [plus2Min,plus2Sec]);
        }
        

        //Draw Screen
        dc.clear();
        if (!isOcti) {
            dc.drawText(dc.getWidth() / 2,dc.getHeight() * 0.25, Graphics.FONT_SYSTEM_TINY, "Week: "+weekCounter, Graphics.TEXT_JUSTIFY_CENTER);
            dc.drawText(dc.getWidth() / 2,dc.getHeight() * 0.4, Graphics.FONT_SMALL, "25 step 1:  "+plus25+" reps", Graphics.TEXT_JUSTIFY_CENTER);
            dc.drawText(dc.getWidth() / 2,dc.getHeight() * 0.55, Graphics.FONT_SMALL, "1 step 1:  "+plus1+" reps", Graphics.TEXT_JUSTIFY_CENTER);
            dc.drawText(dc.getWidth() / 2,dc.getHeight() * 0.70, Graphics.FONT_SYSTEM_XTINY, "4 secs step 4 secs:", Graphics.TEXT_JUSTIFY_CENTER);
            dc.drawText(dc.getWidth() / 2,dc.getHeight() * 0.8, Graphics.FONT_SYSTEM_TINY, plus2, Graphics.TEXT_JUSTIFY_CENTER);

        } else {
            dc.drawText(dc.getWidth() / 3,dc.getHeight() * 0.11, Graphics.FONT_SYSTEM_TINY, "Week: ", Graphics.TEXT_JUSTIFY_CENTER);
            dc.drawText(dc.getWidth() * 0.825,dc.getHeight() * 0.11, Graphics.FONT_SYSTEM_TINY, weekCounter, Graphics.TEXT_JUSTIFY_CENTER);
            dc.drawText(dc.getWidth() / 2,dc.getHeight() * 0.45, Graphics.FONT_SYSTEM_TINY, "25 step 1:  "+plus25+" reps", Graphics.TEXT_JUSTIFY_CENTER);
            dc.drawText(dc.getWidth() / 2,dc.getHeight() * 0.55, Graphics.FONT_SYSTEM_TINY, "1 step 1:  "+plus1+" reps", Graphics.TEXT_JUSTIFY_CENTER);
            dc.drawText(dc.getWidth() / 2,dc.getHeight() * 0.68, Graphics.FONT_SYSTEM_TINY, "4 Secs step 4 Secs:", Graphics.TEXT_JUSTIFY_CENTER);
            dc.drawText(dc.getWidth() / 2,dc.getHeight() * 0.8, Graphics.FONT_SYSTEM_XTINY, plus2, Graphics.TEXT_JUSTIFY_CENTER);
        }
    }


}

