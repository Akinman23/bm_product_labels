<?php
/**
 * bm_product_labels — init.php
 * Registers all hooks used by the addon.
 */

if (!defined('BOOTSTRAP')) { die('Access denied'); }

// Backend: add tab / checkbox on product edit
fn_register_hooks(
    'get_product_data',
    'update_product',
    'delete_product',
    'get_products',
    'update_cart_product',
    'place_order',
    'get_order_info',
    'gather_additional_products_data'
);
