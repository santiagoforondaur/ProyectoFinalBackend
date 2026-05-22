CREATE DATABASE CentroMedicoDB;

USE CentroMedicoDB;

CREATE TABLE Especialidades (
    EspecialidadID INT PRIMARY KEY IDENTITY(1,1),
    Nombre NVARCHAR(100) NOT NULL
);

CREATE TABLE Consultorios (
    ConsultorioID INT PRIMARY KEY IDENTITY(1,1),
    Numero NVARCHAR(10) NOT NULL,
    Piso INT,
    TipoConsultorio VARCHAR(50) 
);

CREATE TABLE Medicos (
    MedicoID INT PRIMARY KEY IDENTITY(1,1),
    Nombre NVARCHAR(50) NOT NULL,
    Apellido NVARCHAR(50) NOT NULL,
    EspecialidadID INT 
    FOREIGN KEY REFERENCES Especialidades(EspecialidadID),
    Email NVARCHAR(100) UNIQUE,
    Licencia NVARCHAR(20) UNIQUE NOT NULL
);

CREATE TABLE Pacientes (
    PacienteID INT PRIMARY KEY IDENTITY(1,1),
    Nombre NVARCHAR(50) NOT NULL,
    Apellido NVARCHAR(50) NOT NULL,
    DNI NVARCHAR(20) UNIQUE NOT NULL,
    FechaNacimiento DATE,
    Telefono VARCHAR(20)
);

CREATE TABLE Medicamentos (
    MedicamentoID INT PRIMARY KEY IDENTITY(1,1),
    Nombre NVARCHAR(100) NOT NULL,
    Descripcion NVARCHAR(255),
    Laboratorio NVARCHAR(100)
);

CREATE TABLE Citas (
    CitaID INT PRIMARY KEY IDENTITY(1,1),
    PacienteID INT 
        FOREIGN KEY REFERENCES Pacientes(PacienteID),
    MedicoID INT 
        FOREIGN KEY REFERENCES Medicos(MedicoID),
    ConsultorioID INT 
        FOREIGN KEY REFERENCES Consultorios(ConsultorioID),
    FechaHora DATETIME NOT NULL,
    Motivo NVARCHAR(255),
    Estado NVARCHAR(20) DEFAULT 'Programada'
);

CREATE TABLE Historias_Clinicas (
    HistoriaID INT PRIMARY KEY IDENTITY(1,1),
    CitaID INT 
        UNIQUE FOREIGN KEY REFERENCES Citas(CitaID),
    Diagnostico NVARCHAR(MAX) NOT NULL,
    Tratamiento NVARCHAR(MAX),
    FechaRegistro DATETIME DEFAULT GETDATE()
);

CREATE TABLE Recetas (
    RecetaID INT PRIMARY KEY IDENTITY(1,1),
    HistoriaID INT 
        FOREIGN KEY REFERENCES Historias_Clinicas(HistoriaID),
    MedicamentoID INT
        FOREIGN KEY REFERENCES Medicamentos(MedicamentoID),
    Dosis NVARCHAR(100),
    Duracion NVARCHAR(50)
);


--INSERCIONES

-- A. Especialidades (Maestra)
INSERT INTO Especialidades (Nombre) VALUES 
('Cardiología'), ('Pediatría'), ('Medicina General'), ('Neurología'), ('Dermatología');

-- B. Consultorios (Maestra)
INSERT INTO Consultorios (Numero, Piso, TipoConsultorio) VALUES 
('101', 1, 'General'), ('102', 1, 'Pediatría'), ('201', 2, 'Especializado'), 
('202', 2, 'Especializado'), ('301', 3, 'Urgencias');

-- C. Medicamentos (Maestra)
INSERT INTO Medicamentos (Nombre, Descripcion, Laboratorio) VALUES 
('Paracetamol', 'Analgésico 500mg', 'PharmaCorp'),
('Amoxicilina', 'Antibiótico 1g', 'BioLife'),
('Ibuprofeno', 'Antiinflamatorio 600mg', 'HealthInc'),
('Omeprazol', 'Protector gástrico', 'MediGlobal'),
('Loratadina', 'Antihistamínico', 'SanoFarma');

-- D. Pacientes (Maestra)
INSERT INTO Pacientes (Nombre, Apellido, DNI, FechaNacimiento, Telefono) VALUES 
('Juan', 'Perez', '12345678A', '1985-05-20', '555-0101'),
('Maria', 'Garcia', '87654321B', '1992-11-10', '555-0202'),
('Carlos', 'Ruiz', '11223344C', '1970-01-15', '555-0303'),
('Ana', 'Lopez', '44332211D', '2005-08-25', '555-0404'),
('Luis', 'Martinez', '55667788E', '1998-03-12', '555-0505');

-- E. Medicos (Depende de Especialidades)
INSERT INTO Medicos (Nombre, Apellido, EspecialidadID, Email, Licencia) VALUES 
('Gregory', 'House', 4, 'house@centro.com', 'MS12345'), 
('Meredith', 'Grey', 3, 'grey@centro.com', 'MS67890'),  
('Shaun', 'Murphy', 2, 'murphy@centro.com', 'MS11111'), 
('Robert', 'Chase', 1, 'chase@centro.com', 'MS22222'),  
('Allison', 'Cameron', 5, 'cameron@centro.com', 'MS33333'); 

-- F. Citas (Depende de Pacientes, Medicos y Consultorios)
INSERT INTO Citas (PacienteID, MedicoID, ConsultorioID, FechaHora, Motivo, Estado) VALUES 
(1, 1, 1, '2023-10-25 09:00', 'Dolor de cabeza crónico', 'Completada'),
(2, 2, 2, '2023-10-25 10:00', 'Chequeo anual', 'Completada'),
(3, 3, 3, '2023-10-26 11:00', 'Control pediátrico hijo', 'Completada'),
(4, 4, 4, '2023-10-26 12:00', 'Arritmia leve', 'Completada'),
(5, 5, 5, '2023-10-27 08:30', 'Erupción cutánea', 'Completada');

-- G. Historias_Clinicas (Depende de Citas)
INSERT INTO Historias_Clinicas (CitaID, Diagnostico, Tratamiento) VALUES 
(1, 'Migraña severa por estrés', 'Reposo y medicación analgésica'),
(2, 'Salud óptima', 'Continuar dieta balanceada'),
(3, 'Crecimiento normal', 'Multivitamínicos'),
(4, 'Hipertensión leve', 'Reducción de sal y ejercicio'),
(5, 'Dermatitis alérgica', 'Crema tópica y antialérgico');

-- H. Recetas (Depende de Historias_Clinicas y Medicamentos)
INSERT INTO Recetas (HistoriaID, MedicamentoID, Dosis, Duracion) VALUES 
(1, 1, '500mg cada 8 horas', '3 días'), 
(1, 3, '600mg si hay dolor fuerte', '2 días'), 
(3, 2, '1g cada 12 horas', '7 días'),
(4, 4, '20mg en ayunas', '30 días'), 
(5, 5, '10mg cada noche', '5 días'); 

-- 3. CONSULTA DE VERIFICACIÓN FINAL
SELECT 
    C.CitaID, 
    P.Nombre + ' ' + P.Apellido AS Paciente, 
    M.Apellido AS Medico, 
    E.Nombre AS Especialidad, 
    H.Diagnostico, 
    Med.Nombre AS Medicamento,
    R.Dosis
FROM Citas C
JOIN Pacientes P ON C.PacienteID = P.PacienteID
JOIN Medicos M ON C.MedicoID = M.MedicoID
JOIN Especialidades E ON M.EspecialidadID = E.EspecialidadID
LEFT JOIN Historias_Clinicas H ON C.CitaID = H.CitaID
LEFT JOIN Recetas R ON H.HistoriaID = R.HistoriaID
LEFT JOIN Medicamentos Med ON R.MedicamentoID = Med.MedicamentoID;

SELECT * FROM Especialidades
SELECT * FROM Consultorios
SELECT * FROM Medicamentos
SELECT * FROM Pacientes
SELECT * FROM Medicos
SELECT * FROM Citas
SELECT * FROM Historias_Clinicas
SELECT * FROM Especialidades
SELECT * FROM Recetas


SELECT 
    E.Nombre AS Especialidad, 
    COUNT(C.CitaID) AS TotalCitas
FROM Citas C
JOIN Medicos M ON C.MedicoID = M.MedicoID
JOIN Especialidades E ON M.EspecialidadID = E.EspecialidadID
GROUP BY E.Nombre;

SELECT C.CitaID, C.FechaHora, C.Motivo, C.Estado
FROM Citas C
JOIN Pacientes P ON C.PacienteID = P.PacienteID
WHERE P.DNI = '12345678A' AND C.Estado = 'Completada';

--En este metodo si se utilizo la ayuda de IA ya que no comprendia su implementacion y funcionamiento
DECLARE @DniBuscado NVARCHAR(20);
SELECT C.CitaID, C.FechaHora, C.Motivo, C.Estado
FROM Citas C
JOIN Pacientes P ON C.PacienteID = P.PacienteID
WHERE P.DNI = @DniBuscado AND C.Estado = 'Completada';