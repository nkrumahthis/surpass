type Student = {
  id: string
  first_name: string
  last_name: string
  other_names: string | null
  studentClass: StudentClass
  isSeminarian: boolean
  email: string | null
  phone: string | null
  learning_area_subjects: LearningAreaSubject[]
  semester_reports: SemesterReports[]
  school: School
}

type School = {
  id: string
  name: string
  address: string
  students: Student[]
}

type Subject = {
  id: string
  name: string
}

type LearningArea = {
  id: string
  name: string
  subjects: Subject[]
}

type StudentClass = {
  id: string
  name: string
  starting_year: number
  finishing_year: number
  students: Student[]
  learning_area: LearningArea
}

type LearningAreaSubject = {
  subject: Subject
  category: "core" | "elective" | "optional"
  is_required: boolean

}

type Term = {
  id: string
  year: number
  index: number
}

type SemesterReports = {
  student: Student
  term: Term
  total_score: number
  average_score: number
  position: number
}
