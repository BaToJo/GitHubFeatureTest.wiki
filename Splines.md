What are they?
--------------
Splines are lines and curves made of points (aka. knots) joined together. They are useful for many kinds of analysis: they are mostly used to track the position and shape of anatomy over time (eg. match the contour of the tongue surface) or act as a fiducial (a reference) for data analysis.

[![Animation showing a spline automatically fit to the tongue surface, as well as following the hyoid, mandible and short-tendon](Pages/Basics-of-Recording-and-Analysis/spline_demo.gif)](Pages/Basics-of-Recording-and-Analysis/spline_demo.gif)

Splines are useful for many kinds of analysis: they can interact with many features of AAA. There are three types of spline, and choosing the right one to use depends on what you want to measure:
 - **Fan Splines** = These use polar coordinates originating from the ultrasound probe: measurements are in angle and distance from the probe.
   > - A fan spline can **NOT** double-back on itself, such as occurs for the shape of the tongue surface in a retroflex `ɻ`, but a 2D spline can.
   > - Fan splines can be used with the Spline Workspace _(a suite of tools for comparing and analysing tongue-surface splines)_ but 2D splines cannot. 
   > - Fan splines can be manually fit to tongues very quickly.
   > - Can be automatically batch fit to the tongue surface quickly with built-in tools in AAA.
   > - The built-in analysis tools for polar coordinates can only be performed on fan splines, such as measuring how the closest point between the tongue     surface and the mouth roof changes over time.
 - **2D Splines** = These use euclidian coordinates: measurements are in _x_, _y_ and pythagorean distances relative to the visible area.
   > - 2D splines allow for any shape, including looping back and intersecting itself.
   > - The built-in analysis tools for euclidian coordinates can only be performed on 2D splines, such as measuring euclidian distances and angles between the knots of two splines or calculating mean-square-distance.
   > - 2D splines can be used for some polar analysis from a different origin, for example approximating Genioglossus muscles relative to the short-tendon.
   > - Can be automatically batch fit to tongue anatomy with built-in tools that interface with DeepLabCut and other machine learning; such tools can only fit 2D splines and cannot fit fan splines.
   > - Splining of video camera data, such as in analysis of lip position/shape, must be done with 2D splines.

Both types of spline can be used for shape-based analysis, for example calculating the dorsum excursion index or the number of inflections, and both types of spline can be manually adjusted at any time.
 - **Fiducial Splines** = These use euclidian coordinates like 2D splines, but a fiducial only has 2 points, so is always a single straight line.
   > - Fiducials are usually used as references for measurements involving other splines, for example acting as a ruler against which to measure something, a boundary to be crossed, or to define a frame of reference.

What can they do, and how can I find them?
------------------------------------------
### Create, edit and change the appearance of splines
- Use the [[Edit Splines dialog|Edit Splines]].
### Automatically fit splines
- For 2D Splines: You can use powerful 3rd-party machine learning tools like [DeepLabCut](https://github.com/articulateinstruments/DeepLabCut-for-Speech-Production) to automatically fit 2D Splines
- For Fan Splines: You can use the very fast tools built-in to AAA, which can be found in the [[Edit Splines dialog|Edit Splines]].
### Import splines from outside AAA
- To import splines such as backups or splines generated using 3rd-party tools, use the [[spline import dialog|Import Splines]].
### Analyse and compare splines
- Most analysis and comparison tools can be found under [[Analysis Values|Analysis Values]]. 
- Additional comparisons can be performed on Fan Splines using the [[Spline Workspace|Spline Workspace]].

----------------------
> ## Technical details
> Splines are defined as a contiguous sequence of knots (points), with each knot joined to the next with a bicubic interpolated curved line.
> 
> Fan splines always have a fixed number of knots, which is equal to the number of fan-lines originating from the virtual probe origin. Each knot on a fan spline must exist somewhere along its radial line. 
> 
> 2D Splines can have any number of knots and each knot can exist anywhere in the visible 2D euclidian space. 