import Toybox.WatchUi;
import Toybox.Graphics;

import Toybox.Time.Gregorian;
import Toybox.Time;

(:background :glance)
class ChallengeCounterGlanceView extends WatchUi.GlanceView {
	
    function initialize() {
      GlanceView.initialize();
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
    
    function onUpdate(dc) {

        var jDayCount = 0;

        //Figure Julian Day (YY followed by what number of the year it is (1-365))
        //Inspiration provided by MESURF88
        var nonLeapYear = [31,28,31,30,31,30,31,31,30,31,30,31];
        var leapYear= [31,29,31,30,31,30,31,31,30,31,30,31];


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

            dc.setColor(Graphics.COLOR_WHITE, Graphics.COLOR_TRANSPARENT);
            dc.drawText(0,dc.getHeight() / 2, Graphics.FONT_LARGE, "Week: "+weekCounter, Graphics.TEXT_JUSTIFY_LEFT | Graphics.TEXT_JUSTIFY_VCENTER);
    }
}
