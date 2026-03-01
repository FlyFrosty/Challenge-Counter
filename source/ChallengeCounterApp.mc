import Toybox.Application;
import Toybox.Lang;
import Toybox.WatchUi;

class ChallengeCounterApp extends Application.AppBase {

    function getGlanceView() {
        return [ new ChallengeCounterGlanceView() ];
    }

    function initialize() {
        AppBase.initialize();
    }


    // Return the initial view of your application here
    function getInitialView() as [Views] or [Views, InputDelegates] {
        return [ new ChallengeCounterView() ];
    }

}

function getApp() as ChallengeCounterApp {
    return Application.getApp() as ChallengeCounterApp;
}