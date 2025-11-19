
FIRST : "AUTHENTICATION(all post request)"

1.https://hellobajar.com/api/register/

{
    "first_name": "niranjan",
    "last_name": "dahal",
    "email": "niranjandahal76@gmail.com",
    "password": "test123"
}

{
    "success": true,
    "message": "User registered successfully. Please verify OTP sent to your email."
}

2.https://hellobajar.com/api/verify-otp/

{
    "email": "niranjandahal76@gmail.com",
    "otp_code": "761180"
}

{
    "success": true,
    "message": "OTP verified successfully. Your account is now active."
}

3.https://hellobajar.com/api/login/

{

    "email": "niranjandahal76@gmail.com",
    "password": "test123"
}

{
    "success": true,
    "refresh": "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ0b2tlbl90eXBlIjoicmVmcmVzaCIsImV4cCI6MTc2NzMzNDc1NSwiaWF0IjoxNzYzMDE0NzU1LCJqdGkiOiIzNmJhNTY0NjM5OTA0YTgyOTMzZDVkNmVmN2M3YzllNSIsInVzZXJfaWQiOjIyfQ.WsNuYIDXWJsfUfd5oyT_FbI4_rk31uQak_HnT1Ib2lg",
    "access": "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ0b2tlbl90eXBlIjoiYWNjZXNzIiwiZXhwIjoxNzY1NjQyNzU1LCJpYXQiOjE3NjMwMTQ3NTUsImp0aSI6IjJmOGE2ZjEyZDNmMTRmOGQ5YzFkOTZiMGZhMWMyMGRlIiwidXNlcl9pZCI6MjJ9.rmv2Jh6qlMno5_DwAFA2YeyMdNXblplynstuetSTRpo",
    "user": {
        "first_name": "niranjan",
        "last_name": "dahal",
        "email": "niranjandahal76@gmail.com",
        "phone": null,
        "gender": null,
        "avatar": null,
        "address": "",
        "city": ""
    }
}

4.https://hellobajar.com/api/forget-password/
{
    "email":"niranjandahal76@gmail.com"
}
{
    "success": true,
    "message": "OTP sent to your email for password reset."
}

5.https://hellobajar.com/api/forget-password/verify-otp/

{
 "email":"niranjandahal76@gmail.com",
 "otp_code":"853447"

}

{
    "success": true,
    "access": "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ0b2tlbl90eXBlIjoiYWNjZXNzIiwiZXhwIjoxNzY1NjQ0NDQ2LCJpYXQiOjE3NjMwMTY0NDYsImp0aSI6Ijg1ZDAyYzk2OTUwZDRlZGVhODg2OTAzZTEzYjNmMjBlIiwidXNlcl9pZCI6MjJ9.9dUeFwcxjuO4XmIUC5rlkbKELe-8XINJoCj17ULfSQE",
    "message": "OTP verified successfully. You can now reset your password."
}

6.https://hellobajar.com/api/resend-otp/

{
    "email":"niranjandahal76@gmail.com"
}

{
    "success": true,
    "message": "Otp resend successfully"
}

7.https://hellobajar.com/api/reset-password/

{
    "new_password":"test123",
    "confirm_password":"test123"
}

in authorization i sent the above access key which i got from backend

{
    "success": true,
    "message": "Password reset successfully"
}

SECOND : "ECOMMERCE PAGES FOR USER ONLY (all get request)"

1.https://hellobajar.com/api/home/

{
    "success": true,
    "sliders": [
        {
            "id": 5,
            "image": "/media/sliders/banner1_QqGfwIv.jpg"
        },
        {
            "id": 4,
            "image": "/media/sliders/banner3_3Cmeged.jpg"
        },
        {
            "id": 3,
            "image": "/media/sliders/banner_egXVZrt.jpg"
        }
    ],
    "categories": [
        {
            "id": 4,
            "name": "Beverage",
            "image": "/media/categories/drink.png"
        },
        {
            "id": 6,
            "name": "Book",
            "image": "/media/categories/stack-of-books.png"
        },
        {
            "id": 2,
            "name": "Clothing",
            "image": "/media/categories/clothes-hanger.png"
        },
        {
            "id": 1,
            "name": "Electronics",
            "image": "/media/categories/electronics.png"
        },
        {
            "id": 3,
            "name": "Food",
            "image": "/media/categories/diet.png"
        },
        {
            "id": 7,
            "name": "Health and Beauty",
            "image": "/media/categories/skin-care.png"
        }
    ],
    "featured_products": [],
    "best_offers_products": []
}

2.https://hellobajar.com/api/new-arrivals/

{
    "success": true,
    "new_arrivals": []
}

3.https://hellobajar.com/api/all-collections/

{
    "success": true,
    "products": []
}

4.https://hellobajar.com/api/search-products/?category_name=Electronics&brand_name=Nike&min_price=500&max_price=2000

{
    "success": true,
    "products": []
}

5.https://hellobajar.com/api/product/10000185

{
    "success": false,
    "error": "No Product matches the given query."
}

6.category prodcuts details . https://hellobajar.com/api/category/1/products/

{
    "success": true,
    "featured_category": "Electronics",
    "products": []
}

THIRD : CART PART USER ONLY (get and post request)

1.https://hellobajar.com/api/cart/(get request) with authorization bearear token with key "authorization" and values that we got while login in user as "acess" value

{
    "success": true,
    "cart_items": []
}


2.https://hellobajar.com/api/cart-add/(post request) with authorization bearear token with key "authorization" and values that we got while login in user as "acess" value

{
    "product_id": 2541558,
    "quantity": 1
}
{
    "success": false,
    "error": "No Product matches the given query."
}

3.https://hellobajar.com/api/cart-update/(post request)with authorization bearear token with key "authorization" and values that we got while login in user as "acess" value

{
    "cart_item_id":100102
}

{
    "success": false,
    "error": "No Cart matches the given query."
}

4.https://hellobajar.com/api/cart-remove/(post request)with authorization bearear token with key "authorization" and values that we got while login in user as "acess" value

{
    "cart_item_id":1
}

{
    "detail": "Authentication credentials were not provided."
}


FOURTH : user profile part (get and post request both )

1.https://hellobajar.com/api/customer-profile/(get request)with authorization bearear token with key "authorization" and values that we got while login in user as "acess" value

{
    "success": true,
    "profile": {
        "first_name": "niranjan",
        "last_name": "dahal",
        "email": "niranjandahal76@gmail.com",
        "phone": null,
        "gender": null,
        "avatar": null,
        "address": "",
        "city": ""
    }
}

2.https://hellobajar.com/api/edit-profile/(post request)with authorization bearear token with key "authorization" and values that we got while login in user as "acess" value

{"first_name":"Sameer",
"last_name":"Baiju",
"email":"sameerbaiju792@gmail.com",
"phone":9843019129,
"gender":"male",
"avatar":"image_url",
"address":"Bhaktapur",
"city":"Bhaktapur"
}


{
    "success": true,
    "message": "Profile updated successfully."
}

3.https://hellobajar.com/api/customer-orders/(get request)with authorization bearear token with key "authorization" and values that we got while login in user as "acess" value

{
    "success": true,
    "orders": []
}

4.https://hellobajar.com/api/customer-order/10/(get request)with authorization bearear token with key "authorization" and values that we got while login in user as "acess" value

{
    "success": false,
    "error": "No Order matches the given query."
}

5.https://hellobajar.com/api/ch(change password post request )with authorization bearear token with key "authorization" and values that we got while login in user as "acess" value

{

    "current_password":"test123",
    "new_password":"test123"
   
}