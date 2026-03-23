<?php
/**
 * bm_product_labels — func.php
 * Core functions and hook callbacks.
 */

if (!defined('BOOTSTRAP')) { die('Access denied'); }

// ─── Constants ───────────────────────────────────────────────────────────────

define('BM_LABEL_MATERIALS', [
    'leather'  => 'Кожа',
    'plastic'  => 'Пластик',
    'cardboard'=> 'Картон',
    'glass'    => 'Стекло',
    'metal'    => 'Металл',
    'fabric'   => 'Ткань',
    'wood'     => 'Дерево',
]);

define('BM_LABEL_SHAPES', [
    'rectangle' => 'Прямоугольник',
    'ellipse'   => 'Эллипс',
    'star'      => 'Звезда',
    'circle'    => 'Круг',
    'triangle'  => 'Треугольник',
    'heart'     => 'Сердце',
    'custom'    => 'Другое',
]);

// ─── Label CRUD ───────────────────────────────────────────────────────────────

/**
 * Get all labels (or a single one by label_id).
 */
function fn_bm_get_labels($params = [], $items_per_page = 0, $lang_code = CART_LANGUAGE)
{
    $condition = '';
    $limit     = '';
    $fields    = 'l.*';

    if (!empty($params['label_id'])) {
        $condition .= db_quote(' AND l.label_id = ?i', $params['label_id']);
    }
    if (!empty($params['status'])) {
        $condition .= db_quote(' AND l.status = ?s', $params['status']);
    }
    if (!empty($params['q'])) {
        $condition .= db_quote(' AND l.name LIKE ?l', '%' . $params['q'] . '%');
    }

    if (!empty($items_per_page)) {
        $params['total_items'] = db_get_field("SELECT COUNT(*) FROM ?:bm_labels l WHERE 1 $condition");
        $limit = db_paginate($params['page'], $items_per_page, $params['total_items']);
    }

    $labels = db_get_array("SELECT $fields FROM ?:bm_labels l WHERE 1 $condition ORDER BY l.label_id DESC $limit");

    if (!empty($labels)) {
        foreach ($labels as &$label) {
            if (!empty($label['image_id'])) {
                $label['image_pair'] = fn_get_image_pairs($label['label_id'], 'bm_label', 'M', true, true, $lang_code);
            }
        }
        unset($label);
    }

    return [$labels, $params];
}

/**
 * Get a single label by ID.
 */
function fn_bm_get_label($label_id, $lang_code = CART_LANGUAGE)
{
    $label = db_get_row("SELECT * FROM ?:bm_labels WHERE label_id = ?i", $label_id);
    if ($label) {
        $label['image_pair'] = fn_get_image_pairs($label_id, 'bm_label', 'M', true, true, $lang_code);
    }
    return $label;
}

/**
 * Create or update a label.
 */
function fn_bm_update_label($data, $label_id = 0, $lang_code = CART_LANGUAGE)
{
    $data = fn_array_merge([
        'name'        => '',
        'description' => '',
        'length'      => 0,
        'width'       => 0,
        'material'    => '',
        'shape'       => '',
        'status'      => 'A',
    ], $data);

    if (empty($data['name'])) {
        fn_set_notification('E', __('error'), 'Label name is required.');
        return false;
    }

    $data['updated'] = TIME;

    if ($label_id) {
        db_query("UPDATE ?:bm_labels SET ?u WHERE label_id = ?i", $data, $label_id);
    } else {
        $data['created'] = TIME;
        $label_id = db_query("INSERT INTO ?:bm_labels ?e", $data);
    }

    // Save image if provided
    if (!empty($_FILES['bm_label_main_image'])) {
        fn_attach_image_pairs('bm_label_main_image', 'bm_label', $label_id, $lang_code);
    }

    return (int) $label_id;
}

/**
 * Delete a label and its image.
 */
function fn_bm_delete_label($label_id)
{
    if (empty($label_id)) { return false; }

    db_query("DELETE FROM ?:bm_labels WHERE label_id = ?i", $label_id);
    fn_delete_image_pairs($label_id, 'bm_label');

    return true;
}

/**
 * Get all active labels as a simple key=>value array for selects.
 */
function fn_bm_get_labels_for_select($lang_code = CART_LANGUAGE)
{
    return db_get_hash_single_array(
        "SELECT label_id, name FROM ?:bm_labels WHERE status = 'A' ORDER BY name ASC",
        ['label_id', 'name']
    );
}

// ─── Product settings ────────────────────────────────────────────────────────

/**
 * Get the allow_labels flag for a product.
 */
function fn_bm_get_product_label_settings($product_id)
{
    return db_get_row("SELECT * FROM ?:bm_product_label_settings WHERE product_id = ?i", $product_id);
}

/**
 * Save the allow_labels flag for a product.
 */
function fn_bm_update_product_label_settings($product_id, $allow_labels)
{
    $exists = db_get_field("SELECT product_id FROM ?:bm_product_label_settings WHERE product_id = ?i", $product_id);
    $data   = ['product_id' => $product_id, 'allow_labels' => (int) (bool) $allow_labels];

    if ($exists) {
        db_query("UPDATE ?:bm_product_label_settings SET ?u WHERE product_id = ?i", $data, $product_id);
    } else {
        db_query("INSERT INTO ?:bm_product_label_settings ?e", $data);
    }
}

// ─── Order label helpers ──────────────────────────────────────────────────────

/**
 * Save label selection for an order line item.
 */
function fn_bm_save_order_label($order_id, $product_id, $cart_id, $label_id)
{
    if (empty($label_id)) { return; }

    $label = fn_bm_get_label($label_id);
    if (!$label) { return; }

    $data = [
        'order_id'   => $order_id,
        'product_id' => $product_id,
        'cart_id'    => $cart_id,
        'label_id'   => $label_id,
        'label_name' => $label['name'],
        'label_data' => serialize($label),
    ];

    db_query("INSERT INTO ?:bm_order_labels ?e", $data);
}

/**
 * Get label data for an order.
 */
function fn_bm_get_order_labels($order_id)
{
    $rows = db_get_array("SELECT * FROM ?:bm_order_labels WHERE order_id = ?i", $order_id);
    $result = [];
    foreach ($rows as $row) {
        $row['label_data'] = unserialize($row['label_data']);
        $result[$row['cart_id']] = $row;
    }
    return $result;
}

// ─── Hooks ───────────────────────────────────────────────────────────────────

/**
 * Hook: get_product_data
 * Attach allow_labels and product label settings to product data.
 */
function fn_bm_product_labels_get_product_data(&$product, $fields, $get_for_editing, $lang_code, $product_id)
{
    if (!empty($product)) {
        $settings = fn_bm_get_product_label_settings($product_id);
        $product['bm_allow_labels'] = !empty($settings['allow_labels']) ? 'Y' : 'N';
    }
}

/**
 * Hook: update_product
 * Save allow_labels checkbox value when product is saved.
 */
function fn_bm_product_labels_update_product($product_data, $product_id, $lang_code, $create)
{
    $allow_labels = !empty($product_data['bm_allow_labels']) && $product_data['bm_allow_labels'] === 'Y';
    fn_bm_update_product_label_settings($product_id, $allow_labels);
}

/**
 * Hook: delete_product
 * Clean up when a product is deleted.
 */
function fn_bm_product_labels_delete_product($product_id)
{
    db_query("DELETE FROM ?:bm_product_label_settings WHERE product_id = ?i", $product_id);
}

/**
 * Hook: gather_additional_products_data
 * Attach label settings to product list queries (for storefront checks).
 */
function fn_bm_product_labels_gather_additional_products_data(&$products, $params, $lang_code)
{
    if (empty($products)) { return; }
    $product_ids = array_keys($products);

    $settings = db_get_hash_single_array(
        "SELECT product_id, allow_labels FROM ?:bm_product_label_settings WHERE product_id IN (?n)",
        ['product_id', 'allow_labels'],
        $product_ids
    );

    foreach ($products as $product_id => &$product) {
        $product['bm_allow_labels'] = !empty($settings[$product_id]) ? 'Y' : 'N';
    }
    unset($product);
}

/**
 * Hook: update_cart_product
 * Store the selected label_id in the cart product options.
 */
function fn_bm_product_labels_update_cart_product(&$cart, &$cart_products, $product_data, $product_id, $amount)
{
    if (!empty($product_data['bm_label_id'])) {
        foreach ($cart_products as &$cp) {
            if ($cp['product_id'] == $product_id) {
                $cp['bm_label_id'] = (int) $product_data['bm_label_id'];
                break;
            }
        }
        unset($cp);
    }
}

/**
 * Hook: place_order
 * Save the label data to the order when it's placed.
 */
function fn_bm_product_labels_place_order($order_id, $action, $order_status, $cart, $auth, $profile_id)
{
    if (empty($cart['products'])) { return; }

    foreach ($cart['products'] as $cart_id => $product) {
        if (!empty($product['bm_label_id'])) {
            fn_bm_save_order_label($order_id, $product['product_id'], $cart_id, $product['bm_label_id']);
        }
    }
}

/**
 * Hook: get_order_info
 * Attach label data to order info for display in admin/user order details.
 */
function fn_bm_product_labels_get_order_info(&$order, $additional_data)
{
    if (empty($order['order_id'])) { return; }

    $order_labels = fn_bm_get_order_labels($order['order_id']);

    if (!empty($order['products']) && !empty($order_labels)) {
        foreach ($order['products'] as $cart_id => &$product) {
            if (!empty($order_labels[$cart_id])) {
                $product['bm_label'] = $order_labels[$cart_id];
            }
        }
        unset($product);
    }
}
