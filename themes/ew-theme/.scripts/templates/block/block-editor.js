import clsx from 'clsx';
import styles from '../BLOCKKEBAB.module.scss?module';
import {useBlockProps} from '@wordpress/block-editor';

/**
 * BLOCKPASCAL gutenberg block editor partial
 * @returns {*}
 * @constructor
 * @param props
 */
export const BLOCKPASCALEditor = (props) => {
	const {attributes} = props;
	const {className} = attributes;

	// Every block needs block props on its root element
	const blockProps = useBlockProps({className: clsx(styles.BLOCKCAMEL, className)});

	return (
		<div {...blockProps}>
			<code>This is new component BLOCKPASCAL</code>
		</div>
	);
};