import clsx from 'clsx';
import styles from '../example-block.module.scss?module';
import {useInnerBlocksProps, useBlockProps} from '@wordpress/block-editor';

/**
 * Example gutenberg block editor partial
 * @returns {*}
 * @constructor
 * @param props
 */
export const ExampleBlockEditor = (props) => {
  const {attributes} = props;
  const {className} = attributes;

  // Every block needs block props on its root element
  const blockProps = useBlockProps({className: clsx(styles.exampleBlock, className)});

  // Create inner block element with locked template (template is defined in the block manifest)
  const innerBlockProps = useInnerBlocksProps({}, {templateLock: 'all'});

  return (
    <div {...blockProps}>
      <code>This is new component ExampleBlock</code>
      <div {...innerBlockProps} />
    </div>
  );
};
