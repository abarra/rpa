import requests
import time
from pprint import pprint

from urllib.parse import quote_plus
import glob
import pathlib
import argparse

def call_planner (domain_pddl, problem_pddl, planner_name='lama-first', 
                  base_url='https://solver.planning.domains:5001'):

    req_body = {
        "domain":domain_pddl,
        "problem":problem_pddl
    }

    # Send job request to solve endpoint
    solve_request_url=requests.post(f"{base_url}/package/{planner_name}/solve", json=req_body).json()

    # Query the result in the job
    celery_result=requests.post(f'{base_url}' + solve_request_url['result'])

    print('Computing...')
    while celery_result.json().get("status","")== 'PENDING':

        # Query the result every 0.5 seconds while the job is executing
        celery_result=requests.post(f'{base_url}' + solve_request_url['result'])
        time.sleep(0.5)

    # pprint(celery_result.json())
    return celery_result.json()

# Load the 
import os,re


def filter_text (text):
    return re.sub(r'[^\x00-\x7F]+', '', text)

'''
def filter_text (text):
    return  quote_plus(text)
'''

'''
    for (root,dirs,file) in os.walk(dir):
        for f in file:
#            print (f'File : {file}')
            if f == filename:
                print (f'Found {filename} as {f}')
                print (dirs)
                found = True
                break
'''
def read_pddl_file (dir,filename,recursive=True):
    found = False


    matching_files=[]
    # After unzipping, a preffix is added to the base name
    if recursive:
        for path in pathlib.Path(dir).rglob(f'*{filename}'):
            matching_files.append (path.absolute())
    else:
        for path in pathlib.Path(dir).glob(f'{filename}'):
            matching_files.append (path.absolute())

    # matching_files = list(glob.iglob(f'{dir}/*/{filename}', recursive=True))
    if len(matching_files)==1:
        first_file = matching_files[0]
        # full_filename = f'{os.getcwd()}/{first_file}
        full_filename=first_file
        # print (f'Opening  {full_filename} as {filename}')
        with open(full_filename, 'r') as file:
            text = file.read()
        text = filter_text(text)
        return text
    else:
        print (f'Found more than one file for {filename}: {matching_files}')
        return None
        


def run_tests (domaindir,basedir,name=None,try_part_1 = False):
    # Poner la carpeta del alumno
    # dir='./MIA_Actividad_2_Claude_4'
    # dir_base_domain='.'
    # dir='./grupo3/Alejandro_Daniel_Herrera'
    # try_part_1 = False

    dir_base_domain = domaindir.strip()
    if name is not None:
        dirs = [f'{basedir}/{name}',]
    else:
        dirs = [ f'{basedir}/{f.name}' for f in os.scandir(basedir) if f.is_dir() ]

    for dir in dirs:
        print (f'\n--------------- Ejecutando en dir={dir} -------------- ')
        # Parte 1
        if try_part_1:
            print ("\n------------------------------------")
            print (f'{dir} PARTE 1')
            print ("------------------------------------\n")

            # Parte 1 (sólo para probar)
            domain_file='rovers_dominio.pddl'
            problem_file='rovers_problema.pddl'

            domain_pddl = read_pddl_file (dir,domain_file)
            problem_pddl = read_pddl_file (dir,problem_file)

            # Ejemplo de llamada a lama-first
            result_lama=call_planner (domain_pddl,problem_pddl)
            print ("Plan=", result_lama['result']['output']['sas_plan'])
            i=result_lama['result']['stdout'].find('Total time')
            print ("STDOUT\n", result_lama['result']['stdout'][i:])

            # Ejemplo de llamada a bfws
            result_bfws=call_planner (domain_pddl,problem_pddl,planner_name='dual-bfws-ffparser')
            print ("Plan=", result_bfws['result']['output'])
            i=result_bfws['result']['stdout'].find('Total time')
            print ("STDOUT\n", result_bfws['result']['stdout'][i:])

        # Parte 2

        print ("\n------------------------------------")
        print (f'{dir} PARTE 2.1')
        print ("------------------------------------\n")

        domain_pddl=None
        problem_pddl=None
        domain_file='rovers_dominio.pddl'
        problem_file='rovers_parte2.1_problema.pddl'

        domain_pddl = read_pddl_file (dir_base_domain,domain_file,recursive=False)
        problem_pddl = read_pddl_file (dir,problem_file)
        if domain_pddl and problem_pddl:
            result_bfws_part21=call_planner (domain_pddl,problem_pddl,planner_name='dual-bfws-ffparser')
            print ("Plan=", result_bfws_part21['result']['output']['plan'])
            i=result_bfws_part21['result']['stdout'].find('Total time')
            print ("STDOUT\n", result_bfws_part21['result']['stdout'][i:])

        print ("\n------------------------------------")
        print (f"{dir} PARTE 2.2")
        print ("------------------------------------\n")

        domain_pddl=None
        problem_pddl=None

        # Cuidado por si entran las dos búsquedas
        problem_file='rovers_parte2.2_problema.pddl'
        domain_pddl = read_pddl_file (dir_base_domain,domain_file,recursive=False)
        problem_pddl = read_pddl_file (dir,problem_file)
        if domain_pddl and problem_pddl:
            result_bfws_part22=call_planner (domain_pddl,problem_pddl,planner_name='dual-bfws-ffparser')
            print ("Plan=", result_bfws_part22['result']['output']['plan'])
            i=result_bfws_part22['result']['stdout'].find('Total time')
            print ("STDOUT\n", result_bfws_part22['result']['stdout'][i:])

        print ("\n------------------------------------")
        print (f"{dir} PARTE 4")
        print ("------------------------------------\n")

        domain_pddl=None
        problem_pddl=None

        # Cuidado por si entran las dos búsquedas
        problem_file='rovers_parte4_problema.pddl'
        domain_file='rovers_parte4_dominio.pddl'
        domain_pddl = read_pddl_file (dir,domain_file)
        problem_pddl = read_pddl_file (dir,problem_file)
        if domain_pddl and problem_pddl:
            result_bfws_part4=call_planner (domain_pddl,problem_pddl,planner_name='dual-bfws-ffparser')
            print ("Plan=", result_bfws_part4['result']['output']['plan'])
            i=result_bfws_part4['result']['stdout'].find('Total time')
            print ("STDOUT\n", result_bfws_part4['result']['stdout'][i:])




if __name__ == '__main__':
    parser = argparse.ArgumentParser(description='Ejecuta tests de la parte 2 y 4 de la actividad')
    parser.add_argument('--domaindir', metavar='domaindir', required=True,
                        help='Carpeta con el dominio base')
    parser.add_argument('--basedir', metavar='basedir', required=True,
                        help='Carpeta general de alumnos')
    parser.add_argument('--name', metavar='name', required=False,
                        help='Nombre de carpeta de alumno')
    args = parser.parse_args()
    run_tests(domaindir = args.domaindir, basedir=args.basedir, name=args.name)