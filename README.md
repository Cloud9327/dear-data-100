Dear Data 100: How Dogs and Humans Read Each Other
Project Overview
This project explores how humans and dogs communicate and interpret each other's signals.

The dataset contains 100 recorded communication events collected through personal observation of interactions between myself and my dog. Each observation records both the signal and the response to that signal.

The Processing sketch visualises these interactions as an interactive network of animated nodes.

Dataset
Total observations: 100

Each row in the dataset represents a single communication event.

Data Fields
Date
Source
Sender
Channel
Signal
Response
Intensity
Source_Note
Misread
Field Descriptions
Date
Date the observation occurred.

Source
Origin of the observation.

Sender
Human or dog.

Channel
Communication method used, such as:

Tone of voice
Body language
Movement
Vocalisation
Gesture
Facial expression
Emotional vibe
Signal
The behaviour or cue being communicated.

Response
The reaction to the signal.

Intensity
Strength of the interaction on a scale from 1–5.

Source_Note
Additional context about the observation.

Misread

0 = Signal correctly interpreted
1 = Signal misunderstood
Visual Encoding
The sketch uses several visual encodings:

Node size = communication intensity
Node colour = sender (human or dog)
Red pulsing ring = misunderstood communication
Network connections = nearby relationships between signals
Interaction
Users can explore the dataset through interaction:

Hover over a node to view details
Click a node to lock the information card
Press S to save a PNG image of the visualisation
Coding
The project uses object-oriented programming.

A custom Signal class stores:

Date
Sender
Signal
Intensity
Misread status
Each row in the CSV file is converted into a Signal object which stores, animates, and displays the data.

Files included:

DearData100.pde – main sketch
Signal.pde – Signal class
Data.csv – dataset containing 100 observations
Creativity (SCAMPER)
Combine
Combines network visualisation, animation, and interaction to create an engaging way to explore communication data.

Modify
Node size is scaled according to intensity and misunderstood signals are highlighted using a pulsing red ring.

Put to Another Use
A visual style commonly used for social or computer networks has been repurposed to represent communication between humans and dogs.

Project Goal
To explore patterns of communication, understanding, and misunderstanding between humans and dogs through an interactive data visualisation created in Processing.
