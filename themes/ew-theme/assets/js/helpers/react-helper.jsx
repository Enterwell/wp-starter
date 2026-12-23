// Imports
import {createContext} from 'react';
import {createRoot} from 'react-dom/client';

/**
 * Context with all the stores given to renderComponent.
 * Read it in components with useContext(StoreContext).
 */
export const StoreContext = createContext({});

/**
 * React helper class.
 */
class ReactHelper {
  /**
     * Renders the react component.
     *
     * @param {*} component Root react component
     * @param {*} root Element in which React will render
     * @param {object} rootStoreObj Object with stores, available through StoreContext
     */
  renderComponent(component, root, rootStoreObj = {}) {
    // Renders the react
    createRoot(root).render(
      <StoreContext value={rootStoreObj}>
        {component}
      </StoreContext>
    );
  }
}

// Exports
export default new ReactHelper();
