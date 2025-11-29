from django.contrib.auth.models import User
from django.db import models

# Create your models here.




class Librarian(models.Model):
    LOGIN = models.ForeignKey(User, on_delete=models.CASCADE)
    name=models.CharField(max_length=100)
    email=models.CharField(max_length=100)
    place=models.CharField(max_length=100)
    phone = models.CharField(max_length=100)
    photo = models.FileField()
    qualification=models.CharField(max_length=100)
    status = models.CharField(max_length=100)

class Students_current(models.Model):
    LOGIN = models.ForeignKey(User, on_delete=models.CASCADE)
    name=models.CharField(max_length=100)
    email=models.CharField(max_length=100)
    department=models.CharField(max_length=100)
    registernumber=models.CharField(max_length=100)
    semester=models.BigIntegerField()
    gender=models.CharField(max_length=100)
    phone=models.CharField(max_length=100)
    photo=models.FileField()
    status = models.CharField(max_length=100)


class Students_old(models.Model):
    LOGIN = models.ForeignKey(User, on_delete=models.CASCADE)
    name = models.CharField(max_length=100)
    email = models.CharField(max_length=100)
    department = models.CharField(max_length=100)
    registernumber = models.CharField(max_length=100)
    gender = models.CharField(max_length=100)
    phone = models.CharField(max_length=100)
    passout = models.CharField(max_length=100)
    status = models.CharField(max_length=100)
    photo = models.FileField()



class Books(models.Model):
    LOGIN=models.ForeignKey(User,on_delete=models.CASCADE)
    name=models.CharField(max_length=100)
    authorname=models.CharField(max_length=100)
    price=models.CharField(max_length=100)
    details=models.CharField(max_length=100)
    language=models.CharField(max_length=100)
    establishedyear=models.CharField(max_length=100)
    image=models.FileField()

# class Booknumber_table(models.Model):
#     BOOK=models.ForeignKey(Books,on_delete=models.CASCADE)
#     serialnumber=models.BigIntegerField()





class Request(models.Model):
    BOOK=models.ForeignKey(Books,on_delete=models.CASCADE)
    LOGIN=models.ForeignKey(User,on_delete=models.CASCADE)
    date=models.DateField()
    status=models.CharField(max_length=50)


class Book_Issue_table(models.Model):
    REQUEST = models.ForeignKey(Request, on_delete=models.CASCADE)
    LOGIN=models.ForeignKey(User,on_delete=models.CASCADE)
    issuedate=models.DateField()
    returndate= models.DateField()
    fine=models.BigIntegerField()
    status=models.CharField(max_length=200)


class Fines(models.Model):
    ISSUE=models.ForeignKey(Book_Issue_table,on_delete=models.CASCADE)
    amount=models.BigIntegerField()
    date=models.DateField()
    status=models.CharField(max_length=200)


class Complaint(models.Model):
    LOGIN = models.ForeignKey(User, on_delete=models.CASCADE)
    complaint=models.CharField(max_length=200)
    date=models.CharField(max_length=200)
    reply=models.CharField(max_length=200)

class Feedback(models.Model):
    LOGIN = models.ForeignKey(User, on_delete=models.CASCADE)
    feedback=models.CharField(max_length=200)
    date=models.CharField(max_length=200)
    rating = models.FloatField()


class Old_Books(models.Model):
    STUDENT=models.ForeignKey(Students_old,on_delete=models.CASCADE)
    name=models.CharField(max_length=100)
    price=models.CharField(max_length=100)
    details=models.CharField(max_length=100)
    language=models.CharField(max_length=100)
    establishedyear=models.CharField(max_length=100)
    image=models.FileField()
    status=models.CharField(max_length=100,default='not donated')
    stock=models.CharField(max_length=100,default=1)

class Old_book_request(models.Model):
    OLD_BOOK=models.ForeignKey(Old_Books,on_delete=models.CASCADE)
    STUDENTS=models.ForeignKey(Students_current,on_delete=models.CASCADE)
    date=models.DateField()
    status=models.CharField(max_length=50)


class Share_book(models.Model):
    OLD_BOOK=models.ForeignKey(Old_Books,on_delete=models.CASCADE)
    LIBRARY=models.ForeignKey(Librarian,on_delete=models.CASCADE)
    date=models.DateField()
    status=models.CharField(max_length=50)


class Chat(models.Model):
    chat = models.CharField(max_length=100)
    date = models.CharField(max_length=100)
    FROMID=models.ForeignKey(User, on_delete=models.CASCADE,related_name="fromid")
    TOID=models.ForeignKey(User, on_delete=models.CASCADE,related_name="toid")