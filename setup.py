from setuptools import find_packages, setup

package_name = 'unit_converter'

setup(
    name=package_name,
    version='0.1.0',
    packages=find_packages(exclude=['test']),
    data_files=[
        ('share/ament_index/resource_index/packages', ['resource/' + package_name]),
        ('share/' + package_name, ['package.xml']),
    ],
    install_requires=['setuptools'],
    zip_safe=True,
    maintainer='s25c1060qa-cmd',
    maintainer_email='s25c1060qa@chibatech.ac.jp',
    description='Convert speed between km/h and m/s over ROS 2 topics.',
    license='BSD-3-Clause',
    tests_require=['pytest'],
    entry_points={
        'console_scripts': [
            'speed_converter = unit_converter.speed_converter:main',
            'angle_converter = unit_converter.angle_converter:main',
        ],
    },
)
