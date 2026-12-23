// Imports
import {actionBound, observable} from 'mobx';
import DateTimeHelper from '../../../helpers/date-time-helper';

// Consts
const INTERVAL_IN_MS = 10;

/**
 * Home view model.
 */
class FrontPageViewModel {
  // Time spent
  @observable accessor timeSpent = 0;
  @observable accessor currentUTCTime = DateTimeHelper.toISOstring(new Date());

  /**
   * Creates the new instance.
   */
  constructor() {
    // Sets the interval
    setInterval(this.onInterval, INTERVAL_IN_MS);
  }

  /**
   * On interval callback.
   */
  @actionBound
  onInterval() {
    // Updates the time spent
    this.timeSpent += INTERVAL_IN_MS;
    this.currentUTCTime = DateTimeHelper.toISOstring(new Date());
  }
}

// Export
export default FrontPageViewModel;
