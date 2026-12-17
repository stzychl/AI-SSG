
import random


plans = {
  "monthly":[1,1200],
  "quarterly":[3,3300],
  "halfyearly":[6,6000],
  "annual":[12,10800]
}


class Member:

  def __init__(self,userId,name,phno,joinDate,plan,expiry):
    self.userId = userId
    self.name = name
    self.phno = phno
    self.joinDate = joinDate
    self.plan = plan
    self.expiry = expiry

  def display(self):
    print("Member ID:",self.userId)
    print("Name:",self.name)
    print("Phone:",self.phno)
    print("Plan:",self.plan)
    print("Join Date:",self.joinDate)
    print("Expiry Date:",self.expiry)


class GymManager:

  def __init__(self):
    self.customers = {}
    self.loadMembers()

  # Calculate expiry date

  def calcExpiry(self,joinDate,n):
    a = joinDate.split("-")
    day = int(a[0])
    month = int(a[1])
    year = int(a[2])

    month += n

    while month > 12:
      month -= 12
      year += 1

    noOfD = 31

    if month == 2:
      if year % 400 == 0 or (year % 4 == 0 and year % 100 != 0):
        noOfD = 29
      else:
        noOfD = 28

    elif month in (4,6,9,11):
      noOfD = 30

    if day > noOfD:
      day = noOfD

    return f"{day:02d}-{month:02d}-{year}"

  # Convert date into comparable number

  def convertDate(self,date):
    a = date.split("-")
    day = int(a[0])
    month = int(a[1])
    year = int(a[2])

    return year*10000 + month*100 + day

  # Load members from file

  def loadMembers(self):
    f = open("members.txt","a")
    f.close()

    f = open("members.txt","r")

    for line in f:
      a = line.strip().split("|")

      userId = int(a[0])

      self.customers[userId] = Member(
        userId,a[1],a[2],a[4],a[3],a[5]
      )

    f.close()

  # Save members into file

  def saveMembers(self):
    f = open("members.txt","w")

    for uid,d in self.customers.items():
      f.write(
        f"{uid}|{d.name}|{d.phno}|{d.plan}|{d.joinDate}|{d.expiry}\n"
      )

    f.close()

  # Register a new member

  def newEntry(self):
    userId = random.randint(1000,9999)

    while userId in self.customers:
      userId = random.randint(1000,9999)

    name = input("Enter Name : ")
    phno = input("Enter Phone No : ")
    joinDate = input("Enter Join Date (DD-MM-YYYY) : ")

    for n,c in plans.items():
      print(f"{n.title()} - {c[0]} Months Cost: Rs.{c[1]}")

    plan = input("Choose Plan: ").lower()

    if plan not in plans:
      print("Invalid Plan!")
      return

    duration = plans[plan][0]
    amount = plans[plan][1]

    expiry = self.calcExpiry(joinDate,duration)

    self.customers[userId] = Member(
      userId,name,phno,joinDate,plan,expiry
    )

    self.saveMembers()

    f = open("payments.txt","a")
    f.write(f"{userId}|{joinDate}|{plan}|{amount}\n")
    f.close()

    print("\nMember Registered Successfully!")
    print(f"User ID: {userId}")
    print(f"Duration: {duration} months")
    print(f"Amount: Rs.{amount}")
    print(f"Expiry Date: {expiry}")

  # Renew membership

  def renewMembership(self):
    userId = int(input("Enter User ID : "))

    if userId not in self.customers:
      print("Member Not Found!")
      return

    member = self.customers[userId]

    print("Name:",member.name)
    print("Current Expiry:",member.expiry)

    today = input("Enter Today's Date (DD-MM-YYYY): ")

    if self.convertDate(member.expiry) >= self.convertDate(today):
      print("Membership is ACTIVE")
      startDate = member.expiry
    else:
      print("Membership EXPIRED")
      startDate = today

    for n,c in plans.items():
      print(f"{n.title()} - {c[0]} Months - Rs.{c[1]}")

    plan = input("Choose New Plan : ").lower()

    if plan not in plans:
      print("Invalid Plan!")
      return

    duration = plans[plan][0]
    amount = plans[plan][1]

    newExpiry = self.calcExpiry(startDate,duration)

    member.plan = plan
    member.expiry = newExpiry

    self.saveMembers()

    f = open("payments.txt","a")
    f.write(f"{userId}|{today}|{plan}|{amount}\n")
    f.close()

    print("\nMembership Renewed!!")
    print("New Plan:",plan)
    print("New Expiry:",newExpiry)
    print("Amount: Rs.",amount)

  # Show nearing expiry and expired members

  def nearingExpiry(self):
    expiryList = []
    expiredList = []

    today = input("Enter Today's Date (DD-MM-YYYY): ")

    for i,d in self.customers.items():
      rem = self.convertDate(d.expiry) - self.convertDate(today)

      if rem >= 0 and rem < 8:
        expiryList.append(f"User ID: {i} Name: {d.name}")

      if rem < 0:
        expiredList.append(f"User ID: {i} Name: {d.name}")

    print("\n===== EXPIRY NEARING =====")

    for i in expiryList:
      print(i)

    print("\n===== EXPIRED MEMBERS =====")

    for i in expiredList:
      print(i)

  # Check membership expiry

  def checkExpiry(self,userId,today):
    rem = self.convertDate(self.customers[userId].expiry) - self.convertDate(today)

    if rem >= 0:
      return 1
    else:
      return 0

  # Record daily check-in

  def checkIn(self):
    userId = int(input("Enter Member ID: "))

    if userId not in self.customers:
      print("Member Not Found!")
      return

    today = input("Enter Today's Date (DD-MM-YYYY): ")

    if self.checkExpiry(userId,today):
      f = open("checkins.txt","a")
      f.write(f"{userId}|{today}\n")
      f.close()
    else:
      print("Membership Expired! Access Denied.")
      return

    print("Check-in Successful!")

  # Monthly check-in count

  def monthlyCheckIns(self):
    userId = int(input("Enter Member ID: "))
    month = input("Enter Month (MM-YYYY): ")

    if userId not in self.customers:
      print("Member Not Found!")
      return

    count = 0

    f = open("checkins.txt","a")
    f.close()

    f = open("checkins.txt","r")

    for line in f:
      a = line.strip().split("|")

      if int(a[0]) == userId:
        date = a[1].split("-")

        if date[1] + "-" + date[2] == month:
          count += 1

    f.close()

    print("\nMember:",self.customers[userId].name)
    print("Month:",month)
    print("Total Check-ins:",count)

  # Monthly revenue report

  def monthlyRevenue(self):
    month = input("Enter Month (MM-YYYY): ")
    revenue = 0

    f = open("payments.txt","a")
    f.close()

    f = open("payments.txt","r")

    for line in f:
      a = line.strip().split("|")

      date = a[1].split("-")

      if date[1] + "-" + date[2] == month:
        revenue += int(a[3])

    f.close()

    print("\nMonth:",month)
    print("Total Revenue: Rs.",revenue)

  # Count active members per plan

  def activeMembers(self):
    today = input("Enter Today's Date (DD-MM-YYYY): ")

    active = {
      "monthly":0,
      "quarterly":0,
      "halfyearly":0,
      "annual":0
    }

    for uid,d in self.customers.items():

      if self.convertDate(d.expiry) >= self.convertDate(today):
        active[d.plan] += 1

    print("\n===== ACTIVE MEMBERS PER PLAN =====")

    for plan,count in active.items():
      print(f"{plan.title()}: {count}")



gym = GymManager()

while True:

  print("\n========== GYM MEMBERSHIP MANAGER ==========")
  print("1. Register Member")
  print("2. Renew Membership")
  print("3. Expiry Report")
  print("4. Check In")
  print("5. Monthly Check-in Count")
  print("6. Monthly Revenue")
  print("7. Active Members Per Plan")
  print("0. Exit")

  choice = input("\nEnter Choice: ")

  if choice == "1":
    gym.newEntry()

  elif choice == "2":
    gym.renewMembership()

  elif choice == "3":
    gym.nearingExpiry()

  elif choice == "4":
    gym.checkIn()

  elif choice == "5":
    gym.monthlyCheckIns()

  elif choice == "6":
    gym.monthlyRevenue()

  elif choice == "7":
    gym.activeMembers()

  elif choice == "0":
    print("Thank You!")
    break

  else:
    print("Invalid Choice!")
