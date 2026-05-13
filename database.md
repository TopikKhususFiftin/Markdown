@startuml
!theme plain
skinparam Linetype ortho
skinparam shadowing false
skinparam class {
    BackgroundColor White
    ArrowColor #2688d4
    BorderColor #2688d4
}

' ---------------- ENTITIES ----------------

entity "departments" as dept {
  * id : INT <<PK>>
  --
  department_name : VARCHAR
  location : VARCHAR
}

entity "employees" as emp {
  * id : INT <<PK>>
  --
  department_id : INT <<FK>>
  first_name : VARCHAR
  last_name : VARCHAR
  email : VARCHAR
  phone : VARCHAR
  job_title : VARCHAR
  hire_date : DATE
  salary : DECIMAL
}

entity "roles" as role {
  * id : INT <<PK>>
  --
  role_name : VARCHAR
}

entity "employee_roles" as er {
  * employee_id : INT <<FK>>
  * role_id : INT <<FK>>
}

entity "clients" as cli {
  * id : INT <<PK>>
  --
  company_name : VARCHAR
  contact_name : VARCHAR
  email : VARCHAR
  phone : VARCHAR
  address : TEXT
}

entity "project_status" as ps {
  * id : INT <<PK>>
  --
  status_name : VARCHAR
}

entity "projects" as proj {
  * id : INT <<PK>>
  --
  client_id : INT <<FK>>
  project_name : VARCHAR
  description : TEXT
  start_date : DATE
  end_date : DATE
  budget : DECIMAL
  status_id : INT <<FK>>
}

entity "project_members" as pm {
  * project_id : INT <<FK>>
  * employee_id : INT <<FK>>
  --
  role : VARCHAR
}

entity "task_status" as ts {
  * id : INT <<PK>>
  --
  status_name : VARCHAR
}

entity "tasks" as task {
  * id : INT <<PK>>
  --
  project_id : INT <<FK>>
  assigned_to : INT <<FK>>
  task_name : VARCHAR
  description : TEXT
  start_date : DATE
  due_date : DATE
  status_id : INT <<FK>>
  priority : VARCHAR
}

entity "timesheets" as time {
  * id : INT <<PK>>
  --
  employee_id : INT <<FK>>
  task_id : INT <<FK>>
  work_date : DATE
  hours_worked : DECIMAL
}

entity "payments" as pay {
  * id : INT <<PK>>
  --
  project_id : INT <<FK>>
  amount : DECIMAL
  payment_date : DATE
  payment_method : VARCHAR
}

' ---------------- RELATIONSHIPS ----------------

emp }|--|| dept
er }|--|| emp
er }|--|| role
proj }|--|| cli
proj }|--|| ps
pm }|--|| proj
pm }|--|| emp
task }|--|| proj
task }|--|| emp
task }|--|| ts
time }|--|| emp
time }|--|| task
pay }|--|| proj

@enduml