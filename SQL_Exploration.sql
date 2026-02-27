
use PortfolioProject

select * from [dbo].[CovidDeaths] where continent is null

DELETE FROM CovidDeaths WHERE continent IS NULL;

--Exploration Queries
--1)Total cases vs Total deaths
select location, date, total_cases, total_deaths, (total_deaths/total_cases)*100 as Death_Percentage
from [dbo].[CovidDeaths] order by location, date

--2)Countries with Highest Infection rate
select location, population, MAX(total_cases) as HighestInfectionCount,
max((total_cases/population))*100 as InfectionPercentage
from CovidDeaths group by location, population

--3)Countries with Highest Death Count
select location, MAX(total_deaths) as TotalDeathCount from [dbo].[CovidDeaths] 
where continent is not null group by location
order by TotalDeathCount desc

--4)Death Count by Continent
select continent, MAX(total_deaths) as TotalDeathCount from [dbo].[CovidDeaths] 
where continent is not null group by continent
order by TotalDeathCount desc

--5)Global Numbers
select date, SUM(new_cases) as TotalCases,
SUM(new_deaths) as TotalDeaths,
SUM(new_deaths)/SUM(new_cases)*100 as DeathPercentage from [dbo].[CovidDeaths] 
where continent is not null
group by date order by date

--Join with Vaccination Data
select dea.location, dea.date, dea.population,
vac.new_vaccinations
from CovidDeaths dea join 
CovidVaccinations vac 
on dea.location=vac.location
and dea.date=vac.date

--6)Rolling Vaccination Count 
select dea.location, dea.date, dea.population,
vac.new_vaccinations,
SUM(vac.new_vaccinations) 
over(partition by dea.location order by dea.location, dea.date) as RollingPeopleVaccinated
from CovidDeaths dea join 
CovidVaccinations vac 
on dea.location=vac.location
and dea.date=vac.date

--7)Vaccination Percentage

with PopvsVac as (
select dea.location, dea.date, dea.population,
vac.new_vaccinations,
SUM(vac.new_vaccinations) 
over(partition by dea.location order by dea.location, dea.date) as RollingPeopleVaccinated
from CovidDeaths dea join 
CovidVaccinations vac 
on dea.location=vac.location
and dea.date=vac.date)
select *,(RollingPeopleVaccinated/population)*100 as VaccinationPercentage 
from PopvsVac

--8)Create View
CREATE VIEW PercentPopulationVaccinated as
select dea.location, dea.date, dea.population,
vac.new_vaccinations,
SUM(vac.new_vaccinations) 
over(partition by dea.location order by dea.location, dea.date) as RollingPeopleVaccinated
from CovidDeaths dea join 
CovidVaccinations vac 
on dea.location=vac.location
and dea.date=vac.date

select * from [dbo].[PercentPopulationVaccinated]

