from datetime import datetime, timedelta
from django.contrib import messages
from django.contrib.auth import authenticate, login, logout
from django.contrib.auth.decorators import login_required
from django.contrib.auth.hashers import make_password, check_password
from django.core.files.storage import FileSystemStorage
from django.http import JsonResponse, HttpResponse
from django.shortcuts import render, redirect
from django.contrib.auth.models import User, Group
from django.db.models import Q



# Create your views here.
from myapp.models import *

def logouts(request):
    logout(request)
    return redirect('/myapp/login_get/')

def index(request):
    return render(request,'index.html')


def login_get(request):
    return render(request,'login_page.html')

def login_post(request):
    username=request.POST['username']
    password=request.POST['password']

    user=authenticate(request,username=username,password=password)


    if user is not None:

        if user.groups.filter(name='admin').exists():
            print('adminiiiiii',user)
            login(request,user)
            return redirect('/myapp/adminhome/')


        elif user.groups.filter(name='librarian').exists():
            login(request,user)
            return redirect('/myapp/librarianhome/')


        else:
            messages.error(request,"invalid username or password")
            return redirect('/myapp/login_get/')
    messages.error(request, "invalid username or password")

    return redirect('/myapp/login_get/')



def adminhome(request):
    return render(request,'admin/home.html')


@login_required(login_url='/myapp/login_get/')
def admin_add_librarian_get(request):
    return render(request,'admin/add_librarian.html')

def admin_add_librarian_post(request):
    name = request.POST['name']
    email = request.POST['email']
    place = request.POST['place']
    phone = request.POST['phone']
    qualification = request.POST['qualification']
    imageUpload = request.FILES['imageUpload']


    fs = FileSystemStorage()
    path = fs.save(imageUpload.name, imageUpload)

    u=User.objects.filter(Q(email=email)|Q(username=email))
    if u.exists():
        return HttpResponse('''<script>alert('Username or Email Already Taken');window.location='/myapp/admin_add_librarian_get/#a'</script>''')


    ab = User.objects.create(
        username=email,
        password=make_password(phone),
        email=email,
        first_name=name
    )

    group, created = Group.objects.get_or_create(name='librarian')
    ab.groups.add(group)


    var = Librarian()
    var.LOGIN = ab
    var.name = name
    var.phone = phone
    var.place = place
    var.email = email
    var.photo = path
    var.qualification = qualification
    var.status = 'Active'
    var.save()

    return redirect('/myapp/admin_view_librarians/')


@login_required(login_url='/myapp/login_get/')
def admin_view_librarians(request):
    var=Librarian.objects.all()
    return render(request, 'admin/view_librarians.html',{'data':var})

def edit_librarian_get(request,id):
    request.session['id']=id
    var=Librarian.objects.get(id=id)
    return render(request, 'admin/edit_librarian.html',{'data':var})

def edit_librarian_post(request):
    name = request.POST['name']
    phone = request.POST['phone']
    place = request.POST['place']
    email = request.POST['email']
    qualification = request.POST['qualification']
    id = request.POST['id']
    var = Librarian.objects.get(id=id)

    user = var.LOGIN
    user.email = email
    user.username = email
    user.save()

    if 'imageUpload' in request.FILES:
        imageUpload = request.FILES['imageUpload']

        fs = FileSystemStorage()
        path = fs.save(imageUpload.name, imageUpload)
        var.photo = path
        var.save()

    var.name = name
    var.phone = phone
    var.place = place
    var.email = email
    var.qualification = qualification
    var.save()
    return redirect('/myapp/admin_view_librarians/')

def delete_librarian(request,id):
    a=Librarian.objects.get(id=id)
    a.delete()
    return redirect('/myapp/admin_view_librarians/')


@login_required(login_url='/myapp/login_get/')
def admin_addbooks_get(request):
    return render(request,'admin/add_books.html')

def admin_addbooks_post(request):
    bookname = request.POST['bookname']
    aname = request.POST['authorname']
    price = request.POST['price']
    details = request.POST['details']
    language = request.POST['language']
    established_year = request.POST['eYear']
    bookimage = request.FILES['bookimage']

    fs = FileSystemStorage()
    path = fs.save(bookimage.name, bookimage)

    pr=Books()
    pr.name=bookname
    pr.authorname=aname
    pr.price=price
    pr.details = details
    pr.language=language
    pr.establishedyear=established_year
    pr.image=path
    pr.LOGIN=request.user
    pr.save()
    messages.success(request, "Book added Successfully")
    return redirect('/myapp/admin_viewbooks_get/')


@login_required(login_url='/myapp/login_get/')
def admin_viewbooks_get(request):
    var = Books.objects.all()
    return render(request,'admin/view_added_books.html',{'data':var})

def admin_book_edit_get(request,id):
    p = Books.objects.get(id=id)
    return render(request,'admin/edit_book.html',{'i':p})


def admin_book_edit_post(request):
    id = request.POST['id']
    bookname = request.POST['bookname']
    aname = request.POST['authorname']
    price = request.POST['price']
    details = request.POST['details']
    language = request.POST['language']
    established_year = request.POST['eYear']

    data = Books.objects.get(id=id)

    if 'bookimage' in request.FILES:
        bookimage = request.FILES['bookimage']
        fs = FileSystemStorage()
        path = fs.save(bookimage.name, bookimage)
        data.image = path

    data.name = bookname
    data.authorname = aname
    data.price = price
    data.details = details
    data.language = language
    data.establishedyear = established_year
    data.save()
    print('ssss',data)
    messages.success(request, 'Book edited')
    return redirect('/myapp/admin_viewbooks_get/')

def admin_book_delete(request,id):
    b=Books.objects.get(id=id)
    b.delete()
    messages.success(request,'Book deleted')
    return redirect('/myapp/admin_viewbooks_get/')

@login_required(login_url='/myapp/login_get/')
def admin_view_complaints(request):
    var=Complaint.objects.all()
    return render(request,'admin/view_complaints.html',{'data':var})


@login_required(login_url='/myapp/login_get/')
def admin_compl_reply_get(request,id):
    i = Complaint.objects.get(id=id)
    return render(request,'admin/compl_reply.html',{'data':i})

def admin_compl_reply_post(request):
    cid=request.POST['cid']
    r=request.POST['reply']
    var=Complaint.objects.get(id=cid)
    var.reply=r
    var.save()
    messages.success(request, 'replied')
    return redirect('/myapp/admin_view_complaints/')

@login_required(login_url='/myapp/login_get/')
def admin_view_curr_studnts(request):
    var = Students_current.objects.all()
    return render(request,'admin/view_curr_students.html',{'data':var})


def verify_curr_student_post(request):
    if request.method=='POST':
        if 'unblock' in request.POST:
            id=request.POST.get('unblock')
            i=Students_current.objects.get(id=id)
            i.status='Active'
            i.save()
            messages.success(request, 'accepted')
            return redirect('/myapp/admin_view_curr_studnts/')
        elif 'block' in request.POST:
            id = request.POST.get('block')
            i = Students_current.objects.get(id=id)
            i.status = 'Blocked'
            i.save()
            messages.success(request, 'blocked')
            return redirect('/myapp/admin_view_curr_studnts/')

@login_required(login_url='/myapp/login_get/')
def admin_view_old_studnts(request):
    var = Students_old.objects.all()
    return render(request,'admin/view_old_students.html',{'data':var})

def verify_old_student_post(request):
    if request.method=='POST':
        if 'unblock' in request.POST:
            id=request.POST.get('unblock')
            i=Students_old.objects.get(id=id)
            i.status='Active'
            i.save()
            messages.success(request, 'accepted')
            return redirect('/myapp/admin_view_old_studnts/')
        elif 'block' in request.POST:
            id = request.POST.get('block')
            i = Students_old.objects.get(id=id)
            i.status = 'Blocked'
            i.save()
            messages.success(request, 'blocked')
            return redirect('/myapp/admin_view_old_studnts/')

@login_required(login_url='/myapp/login_get/')
def admin_view_feedback(request):
    var = Feedback.objects.all()
    return render(request,'admin/view_feedback.html',{'data':var})


@login_required(login_url='/myapp/login_get/')
def admin_change_pwd_get(request):
    return render(request,'admin/change_pwd.html')


def admin_changepassword_post(request):
    oldpasswrd = request.POST["cpassword"]
    newpassword = request.POST["npassword"]
    confirmPassword = request.POST["confirmPassword"]
    print(request.user)
    if newpassword == confirmPassword:
        f = check_password(oldpasswrd, request.user.password)
        if f:
            user = request.user
            user.set_password(newpassword)
            user.save()
            logout(request)  # update_session_auth_hash(request,user)
            messages.success(request, ' password changed success')
            return redirect('/myapp/login_get/')
        else:
            messages.error(request, 'Current password is incorrect.')
            return redirect('/myapp/admin_change_pwd_get/')
    else:
        messages.error(request, 'New passwords do not match.')
        return redirect('/myapp/admin_change_pwd_get/')



#====================================================================
#=======================LIBRARIAN====================================
#====================================================================

def librarianhome(request):
    return render(request,'librarian/home.html')

@login_required(login_url='/myapp/login_get/')
def librarian_addbooks_get(request):
    return render(request,'librarian/add_books.html')

def librarian_addbooks_post(request):
    bookname = request.POST['bookname']
    aname = request.POST['authorname']
    price = request.POST['price']
    details = request.POST['details']
    language = request.POST['language']
    established_year = request.POST['eYear']
    bookimage = request.FILES['bookimage']

    fs = FileSystemStorage()
    path = fs.save(bookimage.name, bookimage)

    pr=Books()
    pr.name=bookname
    pr.authorname=aname
    pr.price=price
    pr.details = details
    pr.language=language
    pr.establishedyear=established_year
    pr.image=path
    pr.LOGIN=request.user
    pr.save()
    messages.success(request, "Book added Successfully")
    return redirect('/myapp/librarian_viewbooks_get/')

@login_required(login_url='/myapp/login_get/')
def librarian_view_all_books_get(request):
    var = Books.objects.all()
    return render(request,'librarian/view_allbooks.html',{'data':var})

@login_required(login_url='/myapp/login_get/')
def librarian_viewbooks_get(request):
    var = Books.objects.filter(LOGIN=request.user)
    return render(request,'librarian/view_added_books.html',{'data':var})

def librarian_book_edit_get(request,id):
    p = Books.objects.get(id=id)
    return render(request,'librarian/edit_books.html',{'i':p})


def librarian_book_edit_post(request):
    id = request.POST['id']
    bookname = request.POST['bookname']
    aname = request.POST['authorname']
    price = request.POST['price']
    details = request.POST['details']
    language = request.POST['language']
    established_year = request.POST['eYear']

    data = Books.objects.get(id=id)

    if 'bookimage' in request.FILES:
        bookimage = request.FILES['bookimage']
        fs = FileSystemStorage()
        path = fs.save(bookimage.name, bookimage)
        data.image = path

    data.name = bookname
    data.authorname = aname
    data.price = price
    data.details = details
    data.language = language
    data.establishedyear = established_year
    data.save()
    print('ssss',data)
    messages.success(request, 'Book edited')
    return redirect('/myapp/librarian_viewbooks_get/')

def librarian_book_delete(request,id):
    b=Books.objects.get(id=id)
    b.delete()
    messages.success(request,'Book deleted')
    return redirect('/myapp/librarian_viewbooks_get/')

@login_required(login_url='/myapp/login_get/')
def librarian_viewrequests_get(request):
    var = Request.objects.all()
    return render(request,'librarian/view_requests.html',{'data':var})


def libr_verify_book_reqsts(request):
    if request.method=='POST':
        if 'accept' in request.POST:
            id=request.POST.get('accept')
            i=Request.objects.get(id=id)
            i.status='Accepted'
            i.save()

            bi=Book_Issue_table()
            bi.REQUEST_id=i.id
            bi.LOGIN_id=i.LOGIN_id
            bi.issuedate=datetime.today()
            bi.returndate=datetime.today() + timedelta(days=14)
            bi.fine=0
            bi.status='Issued'
            bi.save()


            messages.success(request, 'Accepted, Issued successfully')
            return redirect('/myapp/librarian_viewrequests_get/')

        elif 'reject' in request.POST:
            id = request.POST.get('reject')
            i = Request.objects.get(id=id)
            i.status = 'Rejected'
            i.save()

            Book_Issue_table.objects.filter(REQUEST_id=id).delete()
            messages.success(request, 'Rejected')
            return redirect('/myapp/librarian_viewrequests_get/')

@login_required(login_url='/myapp/login_get/')
def librarian_handleissues_get(request):
    var = Book_Issue_table.objects.all()
    return render(request,'librarian/view_issues.html',{'data':var})

def libr_handleissue_post(request):

    if 'returned' in request.POST:
        id=request.POST.get('returned')
        i=Book_Issue_table.objects.get(id=id)
        i.status='Returned'
        i.save()

        messages.success(request, 'Returned Marked successfully')
        return redirect('/myapp/librarian_handleissues_get/')

    elif 'notreturned' in request.POST:
        id = request.POST.get('notreturned')
        i = Book_Issue_table.objects.get(id=id)
        i.status = 'Not-Returned'
        i.save()

        messages.success(request, 'Not-Returned Marked')
        return redirect('/myapp/librarian_handleissues_get/')

@login_required(login_url='/myapp/login_get/')
def addfine_get(request,id):
    p = Book_Issue_table.objects.get(id=id)
    return render(request, 'librarian/add_fine.html', {'i': p})


def addfine_post(request):
    fineamount = request.POST['fineamount']
    issue_id = request.POST['issue_id']

    issue = Book_Issue_table.objects.get(id=issue_id)
    current_fine = issue.fine if issue.fine else 0
    issue.fine = int(current_fine) + int(fineamount)
    issue.save()

    bi=Fines()
    bi.ISSUE=issue
    bi.amount=fineamount
    bi.date=datetime.today()
    bi.status='unpaid'
    bi.save()

    messages.success(request, 'Fine added successfully.')
    return redirect('/myapp/librarian_handleissues_get/')

@login_required(login_url='/myapp/login_get/')
def librarian_finesview_get(request):
    p = Fines.objects.all()
    return render(request, 'librarian/view_added_fines.html', {'data': p})

def librarian_fine_markpaid(request,id):
    p = Fines.objects.get(id=id)
    p.status='paid'
    p.save()
    messages.success(request, 'Fine marked Paid.')
    return redirect('/myapp/librarian_finesview_get/')

def librarian_fine_delete(request,id):
    b=Fines.objects.get(id=id)
    b.delete()
    messages.success(request,'Fine Removed')
    return redirect('/myapp/librarian_finesview_get/')

@login_required(login_url='/myapp/login_get/')
def librarian_view_sharedbooks_get(request):
    p = Share_book.objects.all()
    return render(request, 'librarian/view_sharedbooks.html', {'data': p})


def libr_verify_sharedbooks(request):
    if 'accept' in request.POST:
        id=request.POST.get('accept')
        i=Share_book.objects.get(id=id)
        i.status='Accepted'
        i.save()
        messages.success(request, 'Accepted successfully')
        return redirect('/myapp/librarian_view_sharedbooks_get/')

    elif 'reject' in request.POST:
        id = request.POST.get('reject')
        i = Share_book.objects.get(id=id)

        o=i.OLD_BOOK
        o.status='not donated'
        o.save()

        i.status = 'Rejected'
        i.save()
        print(i.id,'iiiiiiiiiii',o.id,'oooooooooo')

        messages.success(request, 'Rejected')
        return redirect('/myapp/librarian_view_sharedbooks_get/')





#====================================================================
#=======================CURRENTSTUDENT===============================
#====================================================================

def student_login(request):
    if request.method == "POST":
        uname = request.POST.get('Username')
        pwd = request.POST.get('Password')

        user = authenticate(request, username=uname, password=pwd)
        print(user,id,'=======login=====')

        if user is not None:
            login(request, user)
            lid = user.id
            print(lid,'===============lid')
            if user.groups.filter(name="current student").exists():

                s= Students_current.objects.get(LOGIN_id=lid)

                if s.status == 'Active':
                    return JsonResponse({
                        'status': 'ok',
                        'lid': str(lid),
                        'cid': str(s.id),
                        'message': 'Login successful',
                        'type': 'current student'



                    })

                else:
                    return JsonResponse({
                        'status': 'failed',
                        'message': 'Id is not Active.'

                    })
            elif user.groups.filter(name="old student").exists():

                o= Students_old.objects.get(LOGIN_id=lid)

                if o.status == 'Active':
                    return JsonResponse({
                        'status': 'ok',
                        'lid': str(lid),
                        'oid': str(o.id),
                        'message': 'Login successful',
                        'type': 'old student'
                    })
                else:
                    return JsonResponse({
                        'status': 'failed',
                        'message': 'Id is not Active.'
                    })

        else:
            return JsonResponse({
                'status': 'failed',
                'message': 'Invalid username or password'
            })

    else:
        return JsonResponse({
            'status': 'failed',
            'message': 'Only POST requests are allowed'
        })

def crnt_std_register(request):
    name = request.POST['name']
    email = request.POST['email']
    department = request.POST['department']
    gender = request.POST['gender']
    regnumber = request.POST['regnumber']
    sem = request.POST['sem']
    phone = request.POST['phone']
    photo = request.FILES['photo']
    password = request.POST['password']
    cpassword = request.POST['cpassword']

    fs = FileSystemStorage()
    path = fs.save(photo.name, photo)

    if password==cpassword:
        if User.objects.filter(username=email).exists():
            return JsonResponse({'status': 'failed',
                'message': 'Email ID already exists.'})
        user = User.objects.create_user(username=email, password=password, email=email,first_name=name)
        user.groups.add(Group.objects.get(name='current student'))
        user.save()
        res=Students_current(name=name,email=email, department=department,registernumber=regnumber,semester=sem,
                             gender=gender,  phone=phone,photo=path,
                            status='Blocked', LOGIN_id=user.id,)
        res.save()


        return JsonResponse({'status': 'ok',
            'message': 'Account registered successfully.'})
    else:
        return JsonResponse({'status': 'failed',
            'message': 'Passwords do not match.'})





def curr_std_viewprofile(request):
    lid = request.POST['lid']
    print(lid,'login_id================')
    profile = Students_current.objects.get(LOGIN_id=lid)
    print(profile,'-----------------')
    return JsonResponse({'status': 'ok',
                         'name': str(profile.name),
                         'email': str(profile.email),
                         'department': str(profile.department),
                         'registernumber': str(profile.registernumber),
                         'semester': str(profile.semester),
                         'gender': str(profile.gender),
                         'photo': str(profile.photo),
                         'phone':str(profile.phone),})


def cstd_viewlibrarybooks(request):
    n = Books.objects.all()
    data = []
    for i in n:
        data.append({

            'id': str(i.id),
            'name': str(i.name),
            'authorname': str(i.authorname),
            'price': str(i.price),
            'details': str(i.details),
            'language': str(i.language),
            'establishedyear': str(i.establishedyear),
            'image':str(i.image.url),

        })
    print(data,'id=================')
    return JsonResponse({'status': 'ok','data': data})


def cstd_rqst_book(request):
    loginid = request.POST['lid']
    book_id = request.POST['book_id']
    print(loginid,'login id')


    b = Request()
    b.LOGIN_id = loginid
    b.BOOK_id = book_id
    b.status = 'Booked'
    b.date = datetime.now()
    b.save()

    return JsonResponse({'status': 'ok', 'message': 'Book requested successfully.'})


def cstd_view_libraryBooking(request):
    lid = request.POST['lid']
    # userid=usertable.objects.get(login_id=lid).id
    n = Request.objects.filter(LOGIN_id=lid)
    data = []
    for i in n:
        data.append({
            'id':i.id,
            'date':i.date,
            'status':i.status,
            'book':i.BOOK.name,
            'author':i.BOOK.authorname,
            'language':i.BOOK.language,
        })
    print(data)
    return JsonResponse({'status': 'ok', 'data': data})


def cstd_view_oldstudents(request):
    n = Students_old.objects.all()
    data = []
    for i in n:
        data.append({

            'id': str(i.id),
            'name': str(i.name),
            'department': str(i.department),
            'image':str(i.photo.url),
            'phone': str(i.phone),
            'passout': str(i.passout),
        })
    print(data,'id=================')
    return JsonResponse({'status': 'ok','data': data})


def cstd_addFeedback(request):
    feedbk = request.POST['name']
    rating = request.POST['rating']
    loginid = request.POST.get('lid')


    tm = Feedback()
    tm.feedback = feedbk
    tm.LOGIN_id = loginid
    tm.rating = rating
    tm.date=datetime.date()
    tm.save()
    return JsonResponse({'status': 'ok',
    'message': 'successfully submitted.'})

def cstd_viewfeedback(request):
    lid = request.POST['lid']
    print(lid,'id----------------')

    n = Feedback.objects.filter(LOGIN_id=lid)
    data = []
    for i in n:
        data.append({
            'id':i.id,
            'feedback': i.feedback,
            'rating': i.rating,
            'date':i.date
        })
    print(data)
    return JsonResponse({'status': 'ok','data': data})


def cstd_sendComplaint(request):
    compl = request.POST['name']
    loginid = request.POST.get('lid')
    #
    print('fdg------------------------------hj',loginid)

    tm = Complaint()
    tm.complaint = compl
    tm.LOGIN_id = loginid
    tm.reply = 'pending'
    tm.date=datetime.now()
    tm.save()


    return JsonResponse({'status': 'ok',
    'message': 'successfully submitted.'})

def ctsd_viewcomplaint(request):
    lid = request.POST['lid']
    print(lid,'id----------------')

    n = Complaint.objects.filter(LOGIN_id=lid)
    data = []
    for i in n:
        data.append({
            'id':i.id,
            'complaint': i.complaint,
            'replay': i.reply,
            'date':i.date
        })
    print(data)
    return JsonResponse({'status': 'ok','data': data})


def cstd_profileviewforedit(request):
    lid = request.POST['lid']
    print(lid,'-------------------id')
    i = Students_current.objects.get(LOGIN_id=lid)
    print(i.photo.url, 'photo')
    return JsonResponse({
                          'status': 'ok',

                         'name': str(i.name),
                         'department': str(i.department),
                         'registernumber': str(i.registernumber),
                         'gender': str(i.gender),
                         'semester': str(i.semester),
                         'email':str(i.email),
                         'phone':str(i.phone),
                         'photo':str(i.photo.url),



                         })



def cstd_editprofile(request):
    lid = request.POST['lid']
    name = request.POST['name']
    department = request.POST['department']
    registernumber = request.POST['registernumber']
    semester = request.POST['semester']
    gender = request.POST['gender']
    phone = request.POST['phone']
    email = request.POST['email']

    print(name,'=================name')

    i = Students_current.objects.get(LOGIN_id=lid)
    if 'photo' in request.FILES:
        photo = request.FILES['photo']
        fs = FileSystemStorage()
        paths = fs.save(photo.name, photo)
        i.photo = paths
        i.save()


    i.name=name
    i.department=department
    i.registernumber=registernumber
    i.semester=semester
    i.gender=gender
    i.phone = phone
    i.email=email
    i.save()
    return JsonResponse({'status': 'ok',
                         'message': 'Profile edited successfully.'})


def cstd_viewoldbooks(request):

    n = Old_Books.objects.filter(stock=1,status='not donated')
    data = []
    for i in n:
        data.append({
            'id':i.id,
            'book': i.name,
            'price': i.price,
            'details': i.details,
            'language': i.language,
            'establishedyear': i.establishedyear,
            'image': str(i.image.url),
        })
    print(data)
    return JsonResponse({'status': 'ok','data': data})


def cstd_buyoldbooks(request):

    book_id = request.POST['book_id']

    loginid = request.POST['lid']
    student = Students_current.objects.get(LOGIN_id=loginid)

    print('BookID:', book_id)
    print('loginid:', loginid)
    print('Student ID:', student)


    req = Old_book_request()
    req.OLD_BOOK_id = book_id
    req.STUDENTS_id = student.id
    req.date = datetime.today()
    req.status = 'pending'
    req.save()

    b=Old_Books.objects.get(id=book_id)
    b.stock=0
    b.save()

    return JsonResponse({'status': 'ok'})

def cstd_view_oldbookrequests(request):
    lid = request.POST['lid']
    # userid=usertable.objects.get(login_id=lid).id
    n = Old_book_request.objects.filter(STUDENTS__LOGIN_id=lid)
    data = []
    for i in n:
        data.append({
            'id':i.id,
            'oid':i.OLD_BOOK.STUDENT.LOGIN.id,
            'date':i.date,
            'status':i.status,
            'book':i.OLD_BOOK.name,
            'price':i.OLD_BOOK.price,
            'details':i.OLD_BOOK.details,
            'language':i.OLD_BOOK.language,
            'oldname':i.OLD_BOOK.STUDENT.name,
        })
    print(data)
    print(i.OLD_BOOK.STUDENT.name)
    return JsonResponse({'status': 'ok', 'data': data})


# def ctsd_viewissues(request):
#     lid = request.POST['lid']
#     print(lid,'id----------------')
#
#     n = Book_Issue_table.objects.filter(LOGIN_id=lid)
#     fines = Fines.objects.filter(ISSUE=n)
#     data = []
#     for i in n:
#         data.append({
#             'id':i.id,
#             'issuedate': i.issuedate,
#             'returndate': i.returndate,
#             'status': i.status,
#             'book': i.REQUEST.BOOK.name,
#             'fine':i.fine
#         })
#     print(data)
#     return JsonResponse({'status': 'ok','data': data})


def ctsd_viewissues(request):
    lid = request.POST['lid']
    print(lid, 'id----------------')

    n = Book_Issue_table.objects.filter(LOGIN_id=lid)
    data = []
    for i in n:
        finestatus = Fines.objects.filter(ISSUE=i).order_by('-id').values_list('status', flat=True).first() or ''

        data.append({
            'id': i.id,
            'issuedate': i.issuedate,
            'returndate': i.returndate,
            'status': i.status,
            'book': i.REQUEST.BOOK.name,
            'fine': i.fine,
            'finestatus': finestatus
        })

    print(data)
    return JsonResponse({'status': 'ok', 'data': data})






def cstd_payfine(request):
    issue_id = request.POST.get('fine_id')


    fines = Fines.objects.filter(ISSUE_id=issue_id)

    if fines.exists():
        fines.update(status='paid')
        return JsonResponse({'status': 'ok'})
    else:
        return JsonResponse({'status': 'error', 'message': 'No fines found for this issue'})







def cstd_changepassword(request):

    oldpassword = request.POST['oldpassword']
    newpassword = request.POST['newpassword']
    confirmpassword = request.POST['confirmpassword']
    lid = request.POST['lid']
    print(request.POST,'=============')

    user = User.objects.get(id=lid)
    if user.check_password(oldpassword):
        if newpassword == confirmpassword:
            user.set_password(newpassword)
            user.save()
            return JsonResponse({'status': 'ok', 'message': 'Password changed successfully'})
        else:
            return JsonResponse({'status': 'error', 'message': 'Passwords do not match'})
    else:
        return JsonResponse({'status': 'error', 'message': 'Old password incorrect'})



#====================================================================
#=======================OLD_STUDENT==================================
#====================================================================


def old_std_register(request):
    name = request.POST['name']
    email = request.POST['email']
    department = request.POST['department']
    gender = request.POST['gender']
    regnumber = request.POST['regnumber']
    passout = request.POST['passout']
    phone = request.POST['phone']
    photo = request.FILES['photo']
    password = request.POST['password']
    cpassword = request.POST['cpassword']

    fs = FileSystemStorage()
    path = fs.save(photo.name, photo)

    if password==cpassword:
        if User.objects.filter(username=email).exists():
            return JsonResponse({'status': 'failed',
                'message': 'Email ID already exists.'})
        user = User.objects.create_user(username=email, password=password, email=email,first_name=name)
        user.groups.add(Group.objects.get(name='old student'))
        user.save()
        res=Students_old(name=name,email=email, department=department,registernumber=regnumber,passout=passout,
                             gender=gender,  phone=phone,photo=path,
                            status='Blocked', LOGIN_id=user.id,)
        res.save()


        return JsonResponse({'status': 'ok',
            'message': 'Account registered successfully.'})
    else:
        return JsonResponse({'status': 'failed',
            'message': 'Passwords do not match.'})


def old_std_viewprofile(request):
    lid = request.POST['lid']
    print(lid,'login_id================')
    profile = Students_old.objects.get(LOGIN_id=lid)
    print(profile,'-----------------')
    return JsonResponse({'status': 'ok',
                         'name': str(profile.name),
                         'email': str(profile.email),
                         'department': str(profile.department),
                         'registernumber': str(profile.registernumber),
                         'passout': str(profile.passout),
                         'gender': str(profile.gender),
                         'photo': str(profile.photo),
                         'phone':str(profile.phone),})

def oldstd_profileviewforedit(request):
    lid = request.POST['lid']
    print(lid,'-------------------id')
    i = Students_old.objects.get(LOGIN_id=lid)
    print(i.photo.url, 'photo')
    return JsonResponse({
                          'status': 'ok',

                         'name': str(i.name),
                         'department': str(i.department),
                         'registernumber': str(i.registernumber),
                         'gender': str(i.gender),
                         'passout': str(i.passout),
                         'email':str(i.email),
                         'phone':str(i.phone),
                         'photo':str(i.photo.url),



                         })



def oldstd_editprofile(request):
    lid = request.POST['lid']
    name = request.POST['name']
    department = request.POST['department']
    registernumber = request.POST['registernumber']
    passout = request.POST['passout']
    gender = request.POST['gender']
    phone = request.POST['phone']
    email = request.POST['email']

    print(name,'=================name')

    i = Students_old.objects.get(LOGIN_id=lid)
    if 'photo' in request.FILES:
        photo = request.FILES['photo']
        fs = FileSystemStorage()
        paths = fs.save(photo.name, photo)
        i.photo = paths
        i.save()


    i.name=name
    i.department=department
    i.registernumber=registernumber
    i.passout=passout
    i.gender=gender
    i.phone = phone
    i.email=email
    i.save()
    return JsonResponse({'status': 'ok',
                         'message': 'Profile edited successfully.'})

def oldstd_addBook(request):

    name = request.POST['name']
    price = request.POST['price']
    details = request.POST['details']
    photo = request.FILES['photo']
    lang = request.POST['language']
    establishedyear = request.POST['establishedyear']


    loginid = request.POST.get('lid')
    student = Students_old.objects.get(LOGIN_id=loginid)

    print('fdghj',loginid)
    fs = FileSystemStorage()
    path=fs.save(photo.name,photo)


    tm = Old_Books()
    tm.STUDENT_id = student.id
    tm.name = name
    tm.price = price
    tm.details = details
    tm.language = lang
    tm.establishedyear = establishedyear
    tm.image = path
    tm.save()
    return JsonResponse({'status': 'ok',
    'message': 'added successfully.'})



def oldstd_viewaddedbook(request):
    lid = request.POST['lid']
    print(lid,'id')
    n = Old_Books.objects.filter(STUDENT__LOGIN_id=lid,status='not donated')
    print(n,'n')
    data = []
    for i in n:
        data.append({
            'id':i.id,
            'name': i.name,
            'price': i.price,
            'details':i.details,
            'language':i.language,
            'establishedyear':i.establishedyear,
            'photo':i.image.url
        })
    print(data)
    return JsonResponse({'status': 'ok','data': data})


def oldstd_viewbookforedit(request):
    id = request.POST['id']
    print(id,'id')
    i = Old_Books.objects.get(id=id)
    # print(i.photo.url,'==============photo=====')
    return JsonResponse({
                          'status': 'ok',
                         'id': i.id,
                         'name': i.name,
                         'price': i.price,
                         'details': i.details,
                         'language': i.language,
                         'establishedyear': i.establishedyear,
                         'photo': i.image.url
                         })


def oldstd_editbook(request):
    id = request.POST['id']
    name = request.POST['name']
    price = request.POST['price']
    details = request.POST['details']
    language = request.POST['language']
    establishedyear = request.POST['establishedyear']

    print(name,'=================name')

    i = Old_Books.objects.get(id=id)

    if 'photo' in request.FILES:
        photo = request.FILES['photo']
        # print(photo,'=============')


        fs = FileSystemStorage()
        paths = fs.save(photo.name, photo)
        i.image = paths
        i.save()

    print("hhh====================")
    i.name=name
    i.price = price
    i.details=details
    i.language=language
    i.establishedyear=establishedyear
    i.save()
    return JsonResponse({'status': 'ok',
                         'message': 'edited successfully.'})


def oldstd_delete_book(request):
    id=request.POST['id']
    print((id,'idddd'))
    d=Old_Books.objects.filter(id=id).delete()
    return JsonResponse({'status':'ok'})



def oldstd_verifyrequests(request):
    lid = request.POST['lid']
    print(lid, 'login id')
    old_student = Students_old.objects.get(LOGIN_id=lid)
    n = Old_book_request.objects.filter(OLD_BOOK__STUDENT=old_student)
    print(n, 'requests')

    data = []
    for i in n:
        data.append({
            'id': i.id,
            'nid': i.STUDENTS.LOGIN.id,
            'book': i.OLD_BOOK.name,
            'student': i.STUDENTS.name,
            'status': i.status,
            'date': i.date,
            'price': i.OLD_BOOK.price,
        })

    print(data)
    return JsonResponse({'status': 'ok', 'data': data})


def oldstd_approve_rqst(request):
    id=request.POST['id']
    app=Old_book_request.objects.filter(id=id).update(status='approved')
    return JsonResponse({'status':'ok'})

# def oldstd_reject_rqst(request):
#     id=request.POST['id']
#     app=Old_book_request.objects.filter(id=id).update(status='rejected')
#
#     return JsonResponse({'status':'ok'})

def oldstd_reject_rqst(request):
    id = request.POST['id']
    req = Old_book_request.objects.get(id=id)
    req.status = 'rejected'
    req.save()

    book = req.OLD_BOOK
    book.stock = '1'
    book.save()

    return JsonResponse({'status': 'ok'})

def oldstd_viewlibrary(request):
        n = Librarian.objects.all()
        data = []
        for i in n:
            data.append({
                'id': i.id,
                'name': i.name,
                'phone': i.phone,
                'qualification': i.qualification,
                'email': i.email,

            })
        print(data)
        return JsonResponse({'status': 'ok', 'data': data})

def oldstd_donatebook(request):
    book_id = request.POST['book_id']
    loginid = request.POST['lid']
    library_id = request.POST['library_id']

    print('BookID:', book_id)
    print('LoginID:', loginid)
    print('LibraryID:', library_id)


    student = Students_old.objects.get(LOGIN_id=loginid)
    print('Student:', student.name)

    b=Old_Books.objects.filter(id=book_id)
    b.update(status='donated')
    print(b,'gfgfgfgf')
    print(b,'gfgfgfgf')


    req = Share_book()
    req.OLD_BOOK_id = book_id
    req.LIBRARY_id = library_id
    req.date = datetime.today()
    req.status = 'pending'
    req.save()

    return JsonResponse({'status': 'ok'})



def oldstd_viewsharedbooks(request):
    lid = request.POST['lid']
    print(lid,'id')
    n = Share_book.objects.filter(OLD_BOOK__STUDENT__LOGIN_id=lid)

    data = []
    for i in n:
        data.append({
            'id':i.id,
            'book': i.OLD_BOOK.name,
            'library': i.LIBRARY.name,
            'date':i.date,
            'status':i.status,
            'photo': i.OLD_BOOK.image.url

        })
    print(data)
    return JsonResponse({'status': 'ok','data': data})





def oldstd_changepwdPage(request):

    oldpassword = request.POST['oldpassword']
    newpassword = request.POST['newpassword']
    confirmpassword = request.POST['confirmpassword']
    lid = request.POST['lid']
    print(request.POST,'=============')

    user = User.objects.get(id=lid)
    if user.check_password(oldpassword):
        if newpassword == confirmpassword:
            user.set_password(newpassword)
            user.save()
            return JsonResponse({'status': 'ok', 'message': 'Password changed successfully'})
        else:
            return JsonResponse({'status': 'error', 'message': 'Passwords do not match'})
    else:
        return JsonResponse({'status': 'error', 'message': 'Old password incorrect'})


def chatview(request):
    fromid = request.POST["from_id"]
    toid = request.POST["to_id"]

    print(fromid,'fff')
    print(toid,'tttt')

    # lmid = request.POST["lastmsgid"]    from django.db.models import Q

    res = Chat.objects.filter(Q(FROMID_id=fromid, TOID_id=toid) | Q(FROMID_id=toid, TOID_id=fromid)).order_by("id")
    l = []

    for i in res:
        l.append({"id": i.id, "msg": i.chat, "from": i.FROMID_id, "date": i.date, "to": i.TOID_id})

    return JsonResponse({"status":"ok",'data':l})


def chatsend(request):
    FROM_id=request.POST['from_id']
    TOID_id=request.POST['to_id']
    print(FROM_id,'from_id')
    print(TOID_id,'to_id')
    msg=request.POST['message']

    from  datetime import datetime
    c=Chat()
    c.FROMID_id=FROM_id
    c.TOID_id=TOID_id
    c.chat=msg
    c.date=datetime.now()
    c.save()
    return JsonResponse({'status':"ok"})