<?php
/**
 * bm_product_labels — Frontend controller hook (products.post.php)
 * Attaches available labels to the product detail view when allow_labels = Y.
 */

if (!defined('BOOTSTRAP')) { die('Access denied'); }

if ($mode === 'view') {
    $product = Tygh::$app['view']->getTemplateVars('product');

    if (!empty($product['bm_allow_labels']) && $product['bm_allow_labels'] === 'Y') {
        [$labels] = fn_bm_get_labels(['status' => 'A'], 0, CART_LANGUAGE);

        // Attach image URLs for JS consumption
        foreach ($labels as &$label) {
            if (!empty($label['image_pair']['icon']['image_path'])) {
                $label['image_url'] = $label['image_pair']['icon']['image_path'];
            } else {
                $label['image_url'] = '';
            }
        }
        unset($label);

        Tygh::$app['view']->assign('bm_labels', $labels);
        Tygh::$app['view']->assign('bm_materials', BM_LABEL_MATERIALS);
        Tygh::$app['view']->assign('bm_shapes', BM_LABEL_SHAPES);
    }
}
