> ## Contents
> 2. [Introduction](#what-is-deepLabCut)
> 3. [Glossary of terms](#glossary)
> 4. [First-time Setup](#using-deeplabcut-for-the-first-time)
> 5. [Installing DeepLabCut Models](#installing-deeplabcut-models)
> 6. [Analysing data and live-tracking](#using-deeplabcut-in-aaa)
-------------------
System Requirements
-------------------
To use DeepLabCut to fit 2D Splines in AAA, you will need:
 - Windows 10 or later (Windows 7 or 8 might work but are not officially supported; use at your own risk).
 - 3.57 GB free space on your hard drive to install downloaded software to.
 - Analysing recorded data should work on any computer, but if you want real-time tracking as well then you will need a [CUDA compatible GPU](https://en.wikipedia.org/wiki/CUDA) in your computer, and having one will also massively speed up data analysis.

**NB**: You do _not_ need to manually download or install DeepLabCut. Continue reading this page for installation instructions.

-------------------
What is DeepLabCut? 
-------------------
DeepLabCut is open-source software with which you can train machine-learning models to automatically determine the coordinates of real-world objects from images and video. _Articulate Assistant Advanced_ interfaces with it directly so you can automatically annotate ultrasound data and video-camera data with splines just by using the normal AAA menus. 

DeepLabCut can run on any computer running Windows 10 and later (and should also work on Windows 7 and 8, but is untested and not officially supported). If your computer also contains a CUDA GPU then DeepLabCut can use this to process data a lot faster. 

In AAA you can either use DeepLabCut to spline existing recordings, or use it to track anatomy live in real-time. However, for live tracking only a computer with a CUDA GPU (as of the year 2022) can process data fast enough to support real-time tracking. 

DeepLabCut was created by [Mathis, A.](https://scholar.google.co.uk/citations?user=Y1xCzE0AAAAJ), [Mamidanna, P.](https://scholar.google.co.uk/citations?user=5x1hXY8AAAAJ), [Cury, K.M.](https://scholar.google.co.uk/citations?user=KpSNbF4AAAAJ) et al. (2018) ([10.1038/s41593-018-0209-y](https://www.nature.com/articles/s41593-018-0209-y)) with additional software by [Nath, T.](https://scholar.google.co.uk/citations?user=KXmpTjwAAAAJ), [Mathis, A.](https://scholar.google.co.uk/citations?user=Y1xCzE0AAAAJ) et al. (2019) ([10.1038/s41596-019-0176-0](https://www.nature.com/articles/s41596-019-0176-0)) and [Mathis, A.](https://scholar.google.co.uk/citations?user=Y1xCzE0AAAAJ), [Biasi T.](https://www.researchgate.net/profile/Thomas-Biasi) et al. (2021)

--------
Glossary
--------
Some shorthand terms will be used throughout this tutorial:
 - "**Model**" = A neural net's trained memory for a specific task, ie. a standalone bundle of files and folders representing training, which can then be used to automatically plot points on new data.
 - "**DLC**" = DeepLabCut, the software tool for training and using models.

-----------------------------------
Using DeepLabCut for the first time
-----------------------------------
DeepLabCut is a powerful but often complicated software tool. Many people struggle a lot with their first time using it. To make life easier, AAA handles most of the complicated stuff automatically so you can work with a much simpler interface. If you want to use DeepLabCut in a way not covered by AAA's simplified interface, [you can read a tutorial on using DeepLabCut's more advanced features with AAA here](https://github.com/articulateinstruments/DeepLabCut-for-Speech-Production#how-to-use-this-project), but if you just want to fit 2D splines, either individually or as a batch process, just read the rest of this page.

If this is your first time using DeepLabCut, you will first need to manually install a free open-source software tool called [Anaconda](https://docs.conda.io/en/latest/miniconda.html). It is a popular data science tool which AAA will automatically communicate with to install, update and run DeepLabCut. If you already have a full version of Anaconda installed you can use that instead. 

In AAA, you can open the DeepLabCut settings menu either from the `Edit Splines` dialog or from the `Live Tracker` tabs of `Ultrasonic Setup` or `Video Setup`. (These can be accessed by right-clicking on an ultrasound or video display). You will be presented with a few options: one of them will be a place where you should type in the full path to your Anaconda directory (with no trailing backslash):

[![Image showing where to type the full path to your installed Anaconda directory into the Articulate Assistant Advanced Deep Lab Cut options menu](Pages/Using-DeepLabCut-in-AAA/AAA_DeepLabCut_path_small.png)](Pages/Using-DeepLabCut-in-AAA/AAA_DeepLabCut_settings.png)

If you have a [CUDA compatible GPU](https://en.wikipedia.org/wiki/CUDA) then you need to install the [CUDA drivers](https://developer.nvidia.com/cuda-downloads) to benefit from it. Without the correct CUDA drivers, DeepLabCut will still successfully analyse data but will do so by falling-back to using your CPU instead, which will likely be many times slower.

----------------------------
Installing DeepLabCut models
----------------------------
You must make at least one Model available to AAA or else it cannot use DeepLabCut to analyse data. Each Model is trained to perform a specific task, for example annotating tongue and mouth anatomy from mid-sagittal ultrasound images, or annotating lips from camera images captured facing the front of the mouth. 

Models trained by Articulate Instruments for use in speech production analysis and visual feedback are available for [free download here](https://github.com/articulateinstruments/AAA-DeepLabCut-Resources). Over time the models available here may be updated to improve accuracy or performance, or new models might be added to perform different analyses. 

Each model should be a folder containing:
 - `Snapshot` files
 - A `pose_cfg.yaml` file
 - A `AAAmodel` file

Please put each such folder inside the `\DLCModels` folder in your AAA directory. An example of correct folder structure is below.

[![Example of correct file directory structure for installing Deep Lab Cut models](Pages/Using-DeepLabCut-in-AAA/Model_Folder_Structure_Small.png)](Pages/Using-DeepLabCut-in-AAA/Model_Folder_Structure.png)

If no `\DLCModels` folder exists you may not be running a recent enough version of AAA to support integrated DeepLabCut. Consider [updating your AAA version](http://www.articulateinstruments.com/downloads/). If you have a sufficiently recent version of AAA and the folder is still missing, you can safely create it yourself and put the model folders in it, as above.

If you have used DeepLabCut before, you can also use models which you have trained or used previously with AAA, but to use them you must first convert them to DeepLabCut-Live format. [Official documentation on this can be found here.](https://deeplabcut.github.io/DeepLabCut/docs/HelperFunctions.html#new-model-export-function) For example: if your DLC model was in `C:\MyModel` then inside your appropriate DeepLabCut conda environment and within iPython and after importing DeepLabCut, you could use the command `deeplabcut.export_model("C:\MyModel\config.yaml", iteration=None, shuffle=1, trainingsetindex=0, snapshotindex=None, TFGPUinference=True, overwrite=False, make_tar=True)` substituting the other arguments with your own settings. It would then export the model to the folder `C:\MyModel\exported-models`. It may require the folder `\exported-models` to **NOT** exist or the process might fail.

-----------------------
Using DeepLabCut in AAA
-----------------------
Once you have successfully installed all requirements using the instructions above, you are ready to use DeepLabCut! 

In AAA you can **only** fit 2D splines using DeepLabCut due to fan splines being unsuitable for tracking lateral movement of objects. If you really want to use Fan Splines then you can easily convert 2D splines to Fan Splines (or vice versa) by opening the `Edit Splines` dialog and selecting the `Splines` tab, then selecting the spline you wish to convert and clicking the `Convert` button. However, **doing this will destroy information**. 2D splines can double-back on themselves but Fan splines cannot: converting 2D to Fan will preserve only the closest spline surface to the probe origin. Furthermore, there cannot be more or less knots than fan lines, so additional knots may need to be created at arbitrary radii, and knots beyond the range of the fan will be removed.

**In AAA, there are two ways to use DeepLabCut**:

### 1. Analysing existing data
- Open the `Edit Splines` dialog by right-clicking an ultrasound or video display.
- Click on the `Fit Spline` tab and select the `DeepLabCut` option. 
- Click the `DeepLabCut Settings` button above and choose a Model from the list at the bottom. If no Models are available it may be because of an unsuccessful [installation of Models](#installing-deeplabcut-models). 
- Select the `Batch` tab and `Choose Recordings`.
- Select the `Process Batch` tab and tick the checkboxes for the splines you wish for the Model to add to your recording. They will be created as splines with the same names as shown in that list.
- Batch splining many recordings could take a long time if you **don't** have a CUDA GPU: up to twenty times longer than the duration of the recorded data being splined. When you are ready to spline your selected data, click `Process`.

[![Animation showing how to create fitted splines using DeepLabCut](Pages/Using-DeepLabCut-in-AAA/DLC_Spline_Demo2.gif)](Pages/Using-DeepLabCut-in-AAA/DLC_Spline_Demo2.gif)

### 2. Tracking live ultrasound or video feeds
- Open the `Ultrasonic Setup` -> `Display Options` or `Video Setup...` by right-clicking on a live ultrasound or video display.
- Click on the appropriate `Live Tracker` tab and open the `DeepLabCut-Live` settings. 
- Choose a Model from the list at the bottom. If no Models are available it may be because of an unsuccessful [installation of Models](#installing-deeplabcut-models). 
- When you are ready to start live-tracking, select `Live Ultrasonix` or `Live Video` on the left. AAA may pause for up to a minute while it loads a Model. You can change the Model at any time while live-tracking, and doing so will pause tracking while it changes Model.
- AAA does not currently support recording data while simultaneously live-tracking, so live-tracking will be automatically disabled if you start recording.