import {useContext} from 'react';
import {observer} from 'mobx-react';
import {StoreContext} from '../../../helpers/react-helper';

/**
 * Home view.
 */
const FrontPageView = observer(() => {
  const {frontPageVm: vm} = useContext(StoreContext);

  return (
    <div>
      <h1>React radi</h1>
      <img
        style={{display: 'block', margin: '1rem auto'}}
        src="https://i.giphy.com/hGjse6hh37kU8.gif"
        alt="boom"
      />
      <p>
        Trenutno UTC vrijeme je: {vm.currentUTCTime}
        <br/>
        Ovdje ste već {vm.timeSpent / 1000} sekundi.
        <br/>
        To znam jer MobX. 😎
      </p>
    </div>
  );
});

export default FrontPageView;
