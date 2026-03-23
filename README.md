# bm_product_labels — CS-Cart Addon: Product Labels (Бирки товаров)

A CS-Cart addon that introduces a new **"Product Labels" (Бирки)** entity. Administrators can create and manage labels; customers can select a label when purchasing products that have labels enabled. The selected label is stored with the order.

---

## Features

- **New entity: Label (Бирка)** — managed in the admin panel with full CRUD
- Each label has: Name, Description, Image, Length, Width, Material (dropdown), Shape (dropdown)
- **Product setting** — checkbox on each product: "Allow labels" (Разрешить использовать бирки)
- **Storefront** — on the product detail page (when allowed), a selectbox lists all active labels. Selecting one shows its image, description, and specs dynamically (no page reload)
- **Order persistence** — when a product with a selected label is purchased, the label info (ID, name, full snapshot) is saved to the order and shown in order details

---

## Requirements

- CS-Cart 4.x (tested on 4.14+)
- PHP 7.4+
- MySQL 5.7+

---

## Installation

1. Copy the `app/addons/bm_product_labels/` folder into your CS-Cart installation's `app/addons/` directory.
2. Log in to the CS-Cart admin panel.
3. Go to **Add-ons → Manage Add-ons**.
4. Find **Product Labels (Бирки)** in the list and click **Install**.
5. The addon will create its required database tables automatically.

---

## Usage

### Managing Labels (Admin)

Navigate to **Add-ons → Product Labels** (or `admin.php?dispatch=bm_labels.manage`).

- Click **Add label** to create a new label
- Fill in all fields: name, description, image upload, length, width, material, shape
- Set status to **Active** to make the label available on the storefront

### Enabling Labels on a Product

1. Go to **Products → Products** and open any product for editing
2. Scroll to the extra settings section
3. Check **"Allow labels"** (Разрешить использовать бирки)
4. Save the product

### Storefront Behaviour

When a customer visits a product detail page with labels enabled, a dropdown will appear below the add-to-cart area. Selecting a label shows:

- Label image
- Description
- Material, shape, and dimensions

The selected label ID is submitted with the cart form.

### Order Details

In both admin order details and customer order history, the selected label is shown next to the product line — including name, material, shape, and dimensions.

---

## Database Tables

| Table | Purpose |
|---|---|
| `bm_labels` | Stores label entity data |
| `bm_product_label_settings` | Per-product allow_labels flag |
| `bm_order_labels` | Stores label selection per order line item |

---

## File Structure

```
app/addons/bm_product_labels/
├── addon.xml                              Addon manifest
├── init.php                               Hook registrations
├── func.php                               All functions and hook callbacks
├── mysql/
│   └── bm_product_labels.sql             Install/uninstall SQL
├── controllers/
│   ├── backend/
│   │   └── bm_labels.php                 Admin CRUD controller
│   └── frontend/
│       └── products.post.php             Storefront controller hook
├── templates/
│   ├── views/
│   │   └── bm_labels/
│   │       ├── manage.tpl                Admin: labels list
│   │       └── update.tpl               Admin: create/edit form
│   └── hooks/
│       ├── products/
│       │   ├── update_extra.post.tpl     Product edit: checkbox
│       │   └── add_to_cart_extra.post.tpl  Product detail: label selector
│       └── orders/
│           └── products_info.post.tpl   Order detail: label display
└── var/langs/
    ├── en/addons/bm_product_labels.po    English translations
    └── ru/addons/bm_product_labels.po    Russian translations
```

---

## Development

This repository follows a progressive commit history representing real incremental development:

1. Initial scaffold — addon.xml, init.php
2. Database schema
3. Core functions (func.php)
4. Backend controller
5. Admin templates
6. Product edit hook
7. Storefront integration
8. Cart and order data persistence
9. Order display hook
10. Documentation

---

## License

MIT — free to use and modify.
