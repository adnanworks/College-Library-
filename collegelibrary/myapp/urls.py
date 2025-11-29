"""collegelibrary URL Configuration

The `urlpatterns` list routes URLs to views. For more information please see:
    https://docs.djangoproject.com/en/3.2/topics/http/urls/
Examples:
Function views
    1. Add an import:  from my_app import views
    2. Add a URL to urlpatterns:  path('', views.home, name='home')
Class-based views
    1. Add an import:  from other_app.views import Home
    2. Add a URL to urlpatterns:  path('', Home.as_view(), name='home')
Including another URLconf
    1. Import the include() function: from django.urls import include, path
    2. Add a URL to urlpatterns:  path('blog/', include('blog.urls'))
"""
from django.contrib import admin
from django.urls import path

from myapp import views

urlpatterns = [

        path('login_get/', views.login_get),
        path('login_post/', views.login_post),
        path('logouts/', views.logouts),

        path('', views.index),
        path('adminhome/', views.adminhome),

        path('admin_addbooks_get/', views.admin_addbooks_get),
        path('admin_addbooks_post/', views.admin_addbooks_post),
        path('admin_viewbooks_get/', views.admin_viewbooks_get),
        path('admin_book_edit_get/<id>', views.admin_book_edit_get),
        path('admin_book_edit_post/', views.admin_book_edit_post),
        path('admin_book_delete/<id>', views.admin_book_delete),

        path('admin_view_complaints/', views.admin_view_complaints),
        path('admin_compl_reply_get/<id>', views.admin_compl_reply_get),
        path('admin_compl_reply_post/', views.admin_compl_reply_post),

        path('admin_view_curr_studnts/', views.admin_view_curr_studnts),
        path('verify_curr_student_post/', views.verify_curr_student_post),
        path('admin_view_old_studnts/', views.admin_view_old_studnts),
        path('verify_old_student_post/', views.verify_old_student_post),

        path('admin_view_feedback/', views.admin_view_feedback),

        path('admin_add_librarian_get/', views.admin_add_librarian_get),
        path('admin_add_librarian_post/', views.admin_add_librarian_post),
        path('admin_view_librarians/', views.admin_view_librarians),
        path('edit_librarian_get/<id>', views.edit_librarian_get),
        path('edit_librarian_post/', views.edit_librarian_post),
        path('delete_librarian/<id>', views.delete_librarian),

        path('admin_change_pwd_get/', views.admin_change_pwd_get),
        path('admin_changepassword_post/', views.admin_changepassword_post),

#========================librarian============

        path('librarianhome/', views.librarianhome),

        path('librarian_addbooks_get/', views.librarian_addbooks_get),
        path('librarian_addbooks_post/', views.librarian_addbooks_post),
        path('librarian_view_all_books_get/', views.librarian_view_all_books_get),
        path('librarian_viewbooks_get/', views.librarian_viewbooks_get),
        path('librarian_book_edit_get/<id>', views.librarian_book_edit_get),
        path('librarian_book_edit_post/', views.librarian_book_edit_post),
        path('librarian_book_delete/<id>', views.librarian_book_delete),

        path('librarian_viewrequests_get/', views.librarian_viewrequests_get),
        path('libr_verify_book_reqsts/', views.libr_verify_book_reqsts),

        path('librarian_handleissues_get/', views.librarian_handleissues_get),
        path('libr_handleissue_post/', views.libr_handleissue_post),

        path('addfine_get/<id>', views.addfine_get),
        path('addfine_post/', views.addfine_post),
        path('librarian_finesview_get/', views.librarian_finesview_get),
        path('librarian_fine_markpaid/<id>', views.librarian_fine_markpaid),
        path('librarian_fine_delete/<id>', views.librarian_fine_delete),

        path('librarian_view_sharedbooks_get/', views.librarian_view_sharedbooks_get),
        path('libr_verify_sharedbooks/', views.libr_verify_sharedbooks),


#========================current student============


        path('crnt_std_register/', views.crnt_std_register),
        path('student_login/', views.student_login),
        path('curr_std_viewprofile/', views.curr_std_viewprofile),

        path('cstd_viewlibrarybooks/', views.cstd_viewlibrarybooks),
        path('cstd_rqst_book/', views.cstd_rqst_book),
        path('cstd_view_libraryBooking/', views.cstd_view_libraryBooking),

        path('cstd_view_oldstudents/', views.cstd_view_oldstudents),

        path('cstd_addFeedback/', views.cstd_addFeedback),
        path('cstd_viewfeedback/', views.cstd_viewfeedback),

        path('cstd_sendComplaint/', views.cstd_sendComplaint),
        path('ctsd_viewcomplaint/', views.ctsd_viewcomplaint),

        path('cstd_profileviewforedit/', views.cstd_profileviewforedit),
        path('cstd_editprofile/', views.cstd_editprofile),

        path('cstd_viewoldbooks/', views.cstd_viewoldbooks),
        path('cstd_buyoldbooks/', views.cstd_buyoldbooks),
        path('cstd_view_oldbookrequests/', views.cstd_view_oldbookrequests),

        path('ctsd_viewissues/', views.ctsd_viewissues),
        path('cstd_payfine/', views.cstd_payfine),

        path('cstd_changepassword/', views.cstd_changepassword),

#========================old student============

        path('old_std_register/', views.old_std_register),

        path('old_std_viewprofile/', views.old_std_viewprofile),
        path('oldstd_profileviewforedit/', views.oldstd_profileviewforedit),
        path('oldstd_editprofile/', views.oldstd_editprofile),

        path('oldstd_addBook/', views.oldstd_addBook),
        path('oldstd_viewaddedbook/', views.oldstd_viewaddedbook),
        path('oldstd_viewbookforedit/', views.oldstd_viewbookforedit),
        path('oldstd_editbook/', views.oldstd_editbook),
        path('oldstd_delete_book/', views.oldstd_delete_book),

        path('oldstd_viewlibrary/', views.oldstd_viewlibrary),
        path('oldstd_donatebook/', views.oldstd_donatebook),

        path('oldstd_viewsharedbooks/', views.oldstd_viewsharedbooks),


        path('oldstd_verifyrequests/', views.oldstd_verifyrequests),
        path('oldstd_approve_rqst/', views.oldstd_approve_rqst),
        path('oldstd_reject_rqst/', views.oldstd_reject_rqst),

        path('oldstd_changepwdPage/', views.oldstd_changepwdPage),


        path('chatview/', views.chatview),
        path('chatsend/', views.chatsend),



]
