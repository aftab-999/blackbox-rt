<?xml version="1.0" encoding="utf-8"?>
<!DOCTYPE eagle SYSTEM "eagle.dtd">
<eagle version="9.6">
<drawing>
<settings><setting alwaysvectorfont="no"/><setting verticaltext="upwards"/></settings>
<grid distance="0.1" unitdist="inch" unit="inch" style="lines" multiple="1" display="no" altdistance="0.01" altunitdist="inch" altunit="inch"/>
<schematic xreflabel="%F" xrefpart="/%N">
<libraries>
<library name="bbt">
<packages>
<package name="TERM-2"><pad name="1" x="0" y="-2.54" drill="1.3" diameter="2.6" shape="round" rot="R0"/><pad name="2" x="0" y="2.54" drill="1.3" diameter="2.6" shape="round" rot="R0"/><wire x1="-3.5" y1="-5" x2="3.5" y2="-5" width="0.15" layer="21"/><wire x1="3.5" y1="-5" x2="3.5" y2="5" width="0.15" layer="21"/><wire x1="3.5" y1="5" x2="-3.5" y2="5" width="0.15" layer="21"/><wire x1="-3.5" y1="5" x2="-3.5" y2="-5" width="0.15" layer="21"/></package>
<package name="R0805"><smd name="1" x="-0.9125" y="0" dx="1.025" dy="1.4" layer="1" roundness="0"/><smd name="2" x="0.9125" y="0" dx="1.025" dy="1.4" layer="1" roundness="0"/><wire x1="-0.2271" y1="-0.735" x2="0.2271" y2="-0.735" width="0.12" layer="21"/><wire x1="-0.2271" y1="0.735" x2="0.2271" y2="0.735" width="0.12" layer="21"/></package>
<package name="SMB"><smd name="1" x="-2.15" y="0" dx="2.5" dy="2.3" layer="1" roundness="0"/><smd name="2" x="2.15" y="0" dx="2.5" dy="2.3" layer="1" roundness="0"/><wire x1="-3.66" y1="-2.15" x2="-3.66" y2="2.15" width="0.12" layer="21"/><wire x1="-3.66" y1="-2.15" x2="2.15" y2="-2.15" width="0.12" layer="21"/><wire x1="-3.66" y1="2.15" x2="2.15" y2="2.15" width="0.12" layer="21"/></package>
<package name="SMA"><smd name="1" x="-2" y="0" dx="2.5" dy="1.8" layer="1" roundness="0"/><smd name="2" x="2" y="0" dx="2.5" dy="1.8" layer="1" roundness="0"/><wire x1="-3.51" y1="-1.65" x2="-3.51" y2="1.65" width="0.12" layer="21"/><wire x1="-3.51" y1="-1.65" x2="2" y2="-1.65" width="0.12" layer="21"/><wire x1="-3.51" y1="1.65" x2="2" y2="1.65" width="0.12" layer="21"/></package>
<package name="ELEC-8x10"><smd name="1" x="-2.7" y="0" dx="3.3" dy="3.3" layer="1" roundness="0"/><smd name="2" x="2.7" y="0" dx="3.3" dy="3.3" layer="1" roundness="0"/><wire x1="-2" y1="-3.9" x2="2" y2="-3.9" width="0.15" layer="21"/><wire x1="2" y1="-3.9" x2="2" y2="3.9" width="0.15" layer="21"/><wire x1="2" y1="3.9" x2="-2" y2="3.9" width="0.15" layer="21"/><wire x1="-2" y1="3.9" x2="-2" y2="-3.9" width="0.15" layer="21"/></package>
<package name="TO-263-5"><smd name="1" x="-7.65" y="-3.4" dx="4.6" dy="1.1" layer="1" roundness="0"/><smd name="2" x="-7.65" y="-1.7" dx="4.6" dy="1.1" layer="1" roundness="0"/><smd name="3" x="-7.65" y="0" dx="4.6" dy="1.1" layer="1" roundness="0"/><smd name="6" x="1.5" y="0" dx="9.4" dy="10.8" layer="1" roundness="0"/><smd name="4" x="-7.65" y="1.7" dx="4.6" dy="1.1" layer="1" roundness="0"/><smd name="5" x="-7.65" y="3.4" dx="4.6" dy="1.1" layer="1" roundness="0"/><wire x1="-4.825" y1="-5.2" x2="-4.825" y2="-4.25" width="0.12" layer="21"/><wire x1="-4.825" y1="5.2" x2="-4.825" y2="4.25" width="0.12" layer="21"/><wire x1="-3.46" y1="-5.2" x2="-4.825" y2="-5.2" width="0.12" layer="21"/><wire x1="-3.46" y1="5.2" x2="-4.825" y2="5.2" width="0.12" layer="21"/></package>
<package name="IND-12x12"><smd name="1" x="-4.95" y="0" dx="2.9" dy="5.4" layer="1" roundness="0"/><smd name="2" x="4.95" y="0" dx="2.9" dy="5.4" layer="1" roundness="0"/><wire x1="-6.3" y1="-6.3" x2="6.3" y2="-6.3" width="0.12" layer="21"/><wire x1="-6.3" y1="-3.3" x2="-6.3" y2="-6.3" width="0.12" layer="21"/><wire x1="-6.3" y1="6.3" x2="-6.3" y2="3.3" width="0.12" layer="21"/><wire x1="6.3" y1="-6.3" x2="6.3" y2="-3.3" width="0.12" layer="21"/><wire x1="6.3" y1="3.3" x2="6.3" y2="6.3" width="0.12" layer="21"/><wire x1="6.3" y1="6.3" x2="-6.3" y2="6.3" width="0.12" layer="21"/></package>
<package name="SOT-223"><smd name="1" x="-3.15" y="-2.3" dx="2" dy="1.5" layer="1" roundness="0"/><smd name="2" x="-3.15" y="0" dx="2" dy="1.5" layer="1" roundness="0"/><smd name="4" x="3.15" y="0" dx="2" dy="3.8" layer="1" roundness="0"/><smd name="3" x="-3.15" y="2.3" dx="2" dy="1.5" layer="1" roundness="0"/><wire x1="-1.85" y1="-3.41" x2="1.91" y2="-3.41" width="0.12" layer="21"/><wire x1="-1.85" y1="3.41" x2="1.91" y2="3.41" width="0.12" layer="21"/><wire x1="1.91" y1="-3.41" x2="1.91" y2="-2.15" width="0.12" layer="21"/><wire x1="1.91" y1="3.41" x2="1.91" y2="2.15" width="0.12" layer="21"/></package>
<package name="C0805"><smd name="1" x="-0.95" y="0" dx="1" dy="1.45" layer="1" roundness="0"/><smd name="2" x="0.95" y="0" dx="1" dy="1.45" layer="1" roundness="0"/><wire x1="-0.2613" y1="-0.735" x2="0.2613" y2="-0.735" width="0.12" layer="21"/><wire x1="-0.2613" y1="0.735" x2="0.2613" y2="0.735" width="0.12" layer="21"/></package>
<package name="C0603"><smd name="1" x="-0.775" y="0" dx="0.9" dy="0.95" layer="1" roundness="0"/><smd name="2" x="0.775" y="0" dx="0.9" dy="0.95" layer="1" roundness="0"/><wire x1="-0.1406" y1="-0.51" x2="0.1406" y2="-0.51" width="0.12" layer="21"/><wire x1="-0.1406" y1="0.51" x2="0.1406" y2="0.51" width="0.12" layer="21"/></package>
<package name="LQFP-48"><smd name="1" x="-4.1625" y="-2.75" dx="1.475" dy="0.3" layer="1" roundness="0"/><smd name="2" x="-4.1625" y="-2.25" dx="1.475" dy="0.3" layer="1" roundness="0"/><smd name="3" x="-4.1625" y="-1.75" dx="1.475" dy="0.3" layer="1" roundness="0"/><smd name="4" x="-4.1625" y="-1.25" dx="1.475" dy="0.3" layer="1" roundness="0"/><smd name="5" x="-4.1625" y="-0.75" dx="1.475" dy="0.3" layer="1" roundness="0"/><smd name="6" x="-4.1625" y="-0.25" dx="1.475" dy="0.3" layer="1" roundness="0"/><smd name="7" x="-4.1625" y="0.25" dx="1.475" dy="0.3" layer="1" roundness="0"/><smd name="8" x="-4.1625" y="0.75" dx="1.475" dy="0.3" layer="1" roundness="0"/><smd name="9" x="-4.1625" y="1.25" dx="1.475" dy="0.3" layer="1" roundness="0"/><smd name="10" x="-4.1625" y="1.75" dx="1.475" dy="0.3" layer="1" roundness="0"/><smd name="11" x="-4.1625" y="2.25" dx="1.475" dy="0.3" layer="1" roundness="0"/><smd name="12" x="-4.1625" y="2.75" dx="1.475" dy="0.3" layer="1" roundness="0"/><smd name="13" x="-2.75" y="4.1625" dx="0.3" dy="1.475" layer="1" roundness="0"/><smd name="14" x="-2.25" y="4.1625" dx="0.3" dy="1.475" layer="1" roundness="0"/><smd name="15" x="-1.75" y="4.1625" dx="0.3" dy="1.475" layer="1" roundness="0"/><smd name="16" x="-1.25" y="4.1625" dx="0.3" dy="1.475" layer="1" roundness="0"/><smd name="17" x="-0.75" y="4.1625" dx="0.3" dy="1.475" layer="1" roundness="0"/><smd name="18" x="-0.25" y="4.1625" dx="0.3" dy="1.475" layer="1" roundness="0"/><smd name="19" x="0.25" y="4.1625" dx="0.3" dy="1.475" layer="1" roundness="0"/><smd name="20" x="0.75" y="4.1625" dx="0.3" dy="1.475" layer="1" roundness="0"/><smd name="21" x="1.25" y="4.1625" dx="0.3" dy="1.475" layer="1" roundness="0"/><smd name="22" x="1.75" y="4.1625" dx="0.3" dy="1.475" layer="1" roundness="0"/><smd name="23" x="2.25" y="4.1625" dx="0.3" dy="1.475" layer="1" roundness="0"/><smd name="24" x="2.75" y="4.1625" dx="0.3" dy="1.475" layer="1" roundness="0"/><smd name="25" x="4.1625" y="2.75" dx="1.475" dy="0.3" layer="1" roundness="0"/><smd name="26" x="4.1625" y="2.25" dx="1.475" dy="0.3" layer="1" roundness="0"/><smd name="27" x="4.1625" y="1.75" dx="1.475" dy="0.3" layer="1" roundness="0"/><smd name="28" x="4.1625" y="1.25" dx="1.475" dy="0.3" layer="1" roundness="0"/><smd name="29" x="4.1625" y="0.75" dx="1.475" dy="0.3" layer="1" roundness="0"/><smd name="30" x="4.1625" y="0.25" dx="1.475" dy="0.3" layer="1" roundness="0"/><smd name="31" x="4.1625" y="-0.25" dx="1.475" dy="0.3" layer="1" roundness="0"/><smd name="32" x="4.1625" y="-0.75" dx="1.475" dy="0.3" layer="1" roundness="0"/><smd name="33" x="4.1625" y="-1.25" dx="1.475" dy="0.3" layer="1" roundness="0"/><smd name="34" x="4.1625" y="-1.75" dx="1.475" dy="0.3" layer="1" roundness="0"/><smd name="35" x="4.1625" y="-2.25" dx="1.475" dy="0.3" layer="1" roundness="0"/><smd name="36" x="4.1625" y="-2.75" dx="1.475" dy="0.3" layer="1" roundness="0"/><smd name="37" x="2.75" y="-4.1625" dx="0.3" dy="1.475" layer="1" roundness="0"/><smd name="38" x="2.25" y="-4.1625" dx="0.3" dy="1.475" layer="1" roundness="0"/><smd name="39" x="1.75" y="-4.1625" dx="0.3" dy="1.475" layer="1" roundness="0"/><smd name="40" x="1.25" y="-4.1625" dx="0.3" dy="1.475" layer="1" roundness="0"/><smd name="41" x="0.75" y="-4.1625" dx="0.3" dy="1.475" layer="1" roundness="0"/><smd name="42" x="0.25" y="-4.1625" dx="0.3" dy="1.475" layer="1" roundness="0"/><smd name="43" x="-0.25" y="-4.1625" dx="0.3" dy="1.475" layer="1" roundness="0"/><smd name="44" x="-0.75" y="-4.1625" dx="0.3" dy="1.475" layer="1" roundness="0"/><smd name="45" x="-1.25" y="-4.1625" dx="0.3" dy="1.475" layer="1" roundness="0"/><smd name="46" x="-1.75" y="-4.1625" dx="0.3" dy="1.475" layer="1" roundness="0"/><smd name="47" x="-2.25" y="-4.1625" dx="0.3" dy="1.475" layer="1" roundness="0"/><smd name="48" x="-2.75" y="-4.1625" dx="0.3" dy="1.475" layer="1" roundness="0"/><wire x1="-3.61" y1="-3.61" x2="-3.16" y2="-3.61" width="0.12" layer="21"/><wire x1="-3.61" y1="-3.16" x2="-3.61" y2="-3.61" width="0.12" layer="21"/><wire x1="-3.61" y1="3.61" x2="-3.61" y2="3.16" width="0.12" layer="21"/><wire x1="-3.16" y1="3.61" x2="-3.61" y2="3.61" width="0.12" layer="21"/><wire x1="3.16" y1="-3.61" x2="3.61" y2="-3.61" width="0.12" layer="21"/><wire x1="3.61" y1="-3.61" x2="3.61" y2="-3.16" width="0.12" layer="21"/><wire x1="3.61" y1="3.16" x2="3.61" y2="3.61" width="0.12" layer="21"/><wire x1="3.61" y1="3.61" x2="3.16" y2="3.61" width="0.12" layer="21"/></package>
<package name="XTAL-3225"><smd name="1" x="-1.1" y="0.85" dx="1.4" dy="1.2" layer="1" roundness="0"/><smd name="2" x="1.1" y="0.85" dx="1.4" dy="1.2" layer="1" roundness="0"/><smd name="3" x="1.1" y="-0.85" dx="1.4" dy="1.2" layer="1" roundness="0"/><smd name="4" x="-1.1" y="-0.85" dx="1.4" dy="1.2" layer="1" roundness="0"/><wire x1="-2.06" y1="-1.71" x2="-2.06" y2="1.71" width="0.12" layer="21"/><wire x1="-2.06" y1="1.71" x2="2.06" y2="1.71" width="0.12" layer="21"/></package>
<package name="R0603"><smd name="1" x="-0.825" y="0" dx="0.8" dy="0.95" layer="1" roundness="0"/><smd name="2" x="0.825" y="0" dx="0.8" dy="0.95" layer="1" roundness="0"/><wire x1="-0.2373" y1="-0.5225" x2="0.2373" y2="-0.5225" width="0.12" layer="21"/><wire x1="-0.2373" y1="0.5225" x2="0.2373" y2="0.5225" width="0.12" layer="21"/></package>
<package name="TACT-4.5"><smd name="1" x="-3.975" y="-2.25" dx="1.55" dy="1.3" layer="1" roundness="0"/><smd name="2" x="3.975" y="-2.25" dx="1.55" dy="1.3" layer="1" roundness="0"/><smd name="3" x="-3.975" y="2.25" dx="1.55" dy="1.3" layer="1" roundness="0"/><smd name="4" x="3.975" y="2.25" dx="1.55" dy="1.3" layer="1" roundness="0"/><wire x1="-3.15" y1="-3.45" x2="3.15" y2="-3.45" width="0.12" layer="21"/><wire x1="-3.15" y1="-3.2" x2="-3.15" y2="-3.45" width="0.12" layer="21"/><wire x1="-3.15" y1="1.3" x2="-3.15" y2="-1.3" width="0.12" layer="21"/><wire x1="-3.15" y1="3.45" x2="-3.15" y2="3.2" width="0.12" layer="21"/><wire x1="3.15" y1="-3.45" x2="3.15" y2="-3.2" width="0.12" layer="21"/><wire x1="3.15" y1="-1.3" x2="3.15" y2="1.3" width="0.12" layer="21"/><wire x1="3.15" y1="3.2" x2="3.15" y2="3.45" width="0.12" layer="21"/><wire x1="3.15" y1="3.45" x2="-3.15" y2="3.45" width="0.12" layer="21"/></package>
<package name="HDR-1x3"><pad name="1" x="0" y="-2.54" drill="1" diameter="1.7" shape="round" rot="R0"/><pad name="2" x="0" y="0" drill="1" diameter="1.7" shape="round" rot="R0"/><pad name="3" x="0" y="2.54" drill="1" diameter="1.7" shape="round" rot="R0"/><wire x1="-1.27" y1="-3.81" x2="1.27" y2="-3.81" width="0.15" layer="21"/><wire x1="1.27" y1="-3.81" x2="1.27" y2="3.81" width="0.15" layer="21"/><wire x1="1.27" y1="3.81" x2="-1.27" y2="3.81" width="0.15" layer="21"/><wire x1="-1.27" y1="3.81" x2="-1.27" y2="-3.81" width="0.15" layer="21"/></package>
<package name="HDR-1x4"><pad name="1" x="0" y="-3.81" drill="1" diameter="1.7" shape="round" rot="R0"/><pad name="2" x="0" y="-1.27" drill="1" diameter="1.7" shape="round" rot="R0"/><pad name="3" x="0" y="1.27" drill="1" diameter="1.7" shape="round" rot="R0"/><pad name="4" x="0" y="3.81" drill="1" diameter="1.7" shape="round" rot="R0"/><wire x1="-1.27" y1="-5.08" x2="1.27" y2="-5.08" width="0.15" layer="21"/><wire x1="1.27" y1="-5.08" x2="1.27" y2="5.08" width="0.15" layer="21"/><wire x1="1.27" y1="5.08" x2="-1.27" y2="5.08" width="0.15" layer="21"/><wire x1="-1.27" y1="5.08" x2="-1.27" y2="-5.08" width="0.15" layer="21"/></package>
<package name="LGA-16"><smd name="1" x="-1.275" y="-0.75" dx="0.3" dy="0.45" layer="1" roundness="0"/><smd name="2" x="-1.275" y="-0.25" dx="0.3" dy="0.45" layer="1" roundness="0"/><smd name="3" x="-1.275" y="0.25" dx="0.3" dy="0.45" layer="1" roundness="0"/><smd name="4" x="-1.275" y="0.75" dx="0.3" dy="0.45" layer="1" roundness="0"/><smd name="5" x="-0.75" y="1.275" dx="0.3" dy="0.45" layer="1" roundness="0"/><smd name="6" x="-0.25" y="1.275" dx="0.3" dy="0.45" layer="1" roundness="0"/><smd name="7" x="0.25" y="1.275" dx="0.3" dy="0.45" layer="1" roundness="0"/><smd name="8" x="0.75" y="1.275" dx="0.3" dy="0.45" layer="1" roundness="0"/><smd name="9" x="1.275" y="0.75" dx="0.3" dy="0.45" layer="1" roundness="0"/><smd name="10" x="1.275" y="0.25" dx="0.3" dy="0.45" layer="1" roundness="0"/><smd name="11" x="1.275" y="-0.25" dx="0.3" dy="0.45" layer="1" roundness="0"/><smd name="12" x="1.275" y="-0.75" dx="0.3" dy="0.45" layer="1" roundness="0"/><smd name="13" x="0.75" y="-1.275" dx="0.3" dy="0.45" layer="1" roundness="0"/><smd name="14" x="0.25" y="-1.275" dx="0.3" dy="0.45" layer="1" roundness="0"/><smd name="15" x="-0.25" y="-1.275" dx="0.3" dy="0.45" layer="1" roundness="0"/><smd name="16" x="-0.75" y="-1.275" dx="0.3" dy="0.45" layer="1" roundness="0"/><wire x1="-1.6" y1="-1.6" x2="-1.6" y2="-1.1" width="0.1" layer="21"/><wire x1="-1.6" y1="-1.6" x2="-1.1" y2="-1.6" width="0.1" layer="21"/><wire x1="-1.6" y1="1.6" x2="-1.6" y2="1.1" width="0.1" layer="21"/><wire x1="-1.6" y1="1.6" x2="-1.1" y2="1.6" width="0.1" layer="21"/><wire x1="1.1" y1="-1.6" x2="1.6" y2="-1.6" width="0.1" layer="21"/><wire x1="1.6" y1="-1.6" x2="1.6" y2="-1.1" width="0.1" layer="21"/><wire x1="1.6" y1="1.6" x2="1.1" y2="1.6" width="0.1" layer="21"/><wire x1="1.6" y1="1.6" x2="1.6" y2="1.1" width="0.1" layer="21"/></package>
<package name="SOIC-8"><smd name="1" x="-2.475" y="-1.905" dx="1.95" dy="0.6" layer="1" roundness="0"/><smd name="2" x="-2.475" y="-0.635" dx="1.95" dy="0.6" layer="1" roundness="0"/><smd name="3" x="-2.475" y="0.635" dx="1.95" dy="0.6" layer="1" roundness="0"/><smd name="4" x="-2.475" y="1.905" dx="1.95" dy="0.6" layer="1" roundness="0"/><smd name="5" x="2.475" y="1.905" dx="1.95" dy="0.6" layer="1" roundness="0"/><smd name="6" x="2.475" y="0.635" dx="1.95" dy="0.6" layer="1" roundness="0"/><smd name="7" x="2.475" y="-0.635" dx="1.95" dy="0.6" layer="1" roundness="0"/><smd name="8" x="2.475" y="-1.905" dx="1.95" dy="0.6" layer="1" roundness="0"/><wire x1="-2.06" y1="-2.56" x2="2.06" y2="-2.56" width="0.12" layer="21"/><wire x1="-2.06" y1="-2.465" x2="-2.06" y2="-2.56" width="0.12" layer="21"/><wire x1="-2.06" y1="2.56" x2="-2.06" y2="2.465" width="0.12" layer="21"/><wire x1="2.06" y1="-2.56" x2="2.06" y2="-2.465" width="0.12" layer="21"/><wire x1="2.06" y1="2.465" x2="2.06" y2="2.56" width="0.12" layer="21"/><wire x1="2.06" y1="2.56" x2="-2.06" y2="2.56" width="0.12" layer="21"/></package>
<package name="SOT-23"><smd name="1" x="-0.9375" y="-0.95" dx="1.475" dy="0.6" layer="1" roundness="0"/><smd name="2" x="-0.9375" y="0.95" dx="1.475" dy="0.6" layer="1" roundness="0"/><smd name="3" x="0.9375" y="0" dx="1.475" dy="0.6" layer="1" roundness="0"/><wire x1="-0.76" y1="-1.56" x2="0.76" y2="-1.56" width="0.12" layer="21"/><wire x1="-0.76" y1="-1.51" x2="-0.76" y2="-1.56" width="0.12" layer="21"/><wire x1="-0.76" y1="0.39" x2="-0.76" y2="-0.39" width="0.12" layer="21"/><wire x1="-0.76" y1="1.56" x2="-0.76" y2="1.51" width="0.12" layer="21"/><wire x1="0.76" y1="-1.56" x2="0.76" y2="-0.56" width="0.12" layer="21"/><wire x1="0.76" y1="0.56" x2="0.76" y2="1.56" width="0.12" layer="21"/><wire x1="0.76" y1="1.56" x2="-0.76" y2="1.56" width="0.12" layer="21"/></package>
<package name="HDR-1x2"><pad name="1" x="0" y="-1.27" drill="1" diameter="1.7" shape="round" rot="R0"/><pad name="2" x="0" y="1.27" drill="1" diameter="1.7" shape="round" rot="R0"/><wire x1="-1.27" y1="-2.54" x2="1.27" y2="-2.54" width="0.15" layer="21"/><wire x1="1.27" y1="-2.54" x2="1.27" y2="2.54" width="0.15" layer="21"/><wire x1="1.27" y1="2.54" x2="-1.27" y2="2.54" width="0.15" layer="21"/><wire x1="-1.27" y1="2.54" x2="-1.27" y2="-2.54" width="0.15" layer="21"/></package>
<package name="TERM-3"><pad name="1" x="0" y="-5.08" drill="1.3" diameter="2.6" shape="round" rot="R0"/><pad name="2" x="0" y="0" drill="1.3" diameter="2.6" shape="round" rot="R0"/><pad name="3" x="0" y="5.08" drill="1.3" diameter="2.6" shape="round" rot="R0"/><wire x1="-3.5" y1="-7.5" x2="3.5" y2="-7.5" width="0.15" layer="21"/><wire x1="3.5" y1="-7.5" x2="3.5" y2="7.5" width="0.15" layer="21"/><wire x1="3.5" y1="7.5" x2="-3.5" y2="7.5" width="0.15" layer="21"/><wire x1="-3.5" y1="7.5" x2="-3.5" y2="-7.5" width="0.15" layer="21"/></package>
<package name="HDR-2x4"><pad name="1" x="-1.27" y="-3.81" drill="1" diameter="1.7" shape="round" rot="R0"/><pad name="2" x="1.27" y="-3.81" drill="1" diameter="1.7" shape="round" rot="R0"/><pad name="3" x="-1.27" y="-1.27" drill="1" diameter="1.7" shape="round" rot="R0"/><pad name="4" x="1.27" y="-1.27" drill="1" diameter="1.7" shape="round" rot="R0"/><pad name="5" x="-1.27" y="1.27" drill="1" diameter="1.7" shape="round" rot="R0"/><pad name="6" x="1.27" y="1.27" drill="1" diameter="1.7" shape="round" rot="R0"/><pad name="7" x="-1.27" y="3.81" drill="1" diameter="1.7" shape="round" rot="R0"/><pad name="8" x="1.27" y="3.81" drill="1" diameter="1.7" shape="round" rot="R0"/><wire x1="-2.27" y1="-5.08" x2="2.27" y2="-5.08" width="0.15" layer="21"/><wire x1="2.27" y1="-5.08" x2="2.27" y2="5.08" width="0.15" layer="21"/><wire x1="2.27" y1="5.08" x2="-2.27" y2="5.08" width="0.15" layer="21"/><wire x1="-2.27" y1="5.08" x2="-2.27" y2="-5.08" width="0.15" layer="21"/></package>
<package name="LED0805"><smd name="1" x="-0.9375" y="0" dx="0.975" dy="1.4" layer="1" roundness="0"/><smd name="2" x="0.9375" y="0" dx="0.975" dy="1.4" layer="1" roundness="0"/><wire x1="-1.685" y1="-0.96" x2="-1.685" y2="0.96" width="0.12" layer="21"/><wire x1="-1.685" y1="0.96" x2="1" y2="0.96" width="0.12" layer="21"/><wire x1="1" y1="-0.96" x2="-1.685" y2="-0.96" width="0.12" layer="21"/></package>
</packages><symbols>
<symbol name="TERM-2"><wire x1="-6.35" y1="-3.81" x2="6.35" y2="-3.81" width="0.15" layer="94"/><wire x1="6.35" y1="-3.81" x2="6.35" y2="3.81" width="0.15" layer="94"/><wire x1="6.35" y1="3.81" x2="-6.35" y2="3.81" width="0.15" layer="94"/><wire x1="-6.35" y1="3.81" x2="-6.35" y2="-3.81" width="0.15" layer="94"/></symbol>
<symbol name="R0805"><wire x1="-1" y1="-2.54" x2="-1" y2="2.54" width="0.15" layer="94"/><wire x1="-1" y1="2.54" x2="1" y2="2.54" width="0.15" layer="94"/><wire x1="1" y1="2.54" x2="1" y2="-2.54" width="0.15" layer="94"/><wire x1="1" y1="-2.54" x2="-1" y2="-2.54" width="0.15" layer="94"/><pin name="1" x="-5.08" y="0" visible="pin" length="middle" direction="in" rot="R0"/><pin name="2" x="5.08" y="0" visible="pin" length="middle" direction="out" rot="R180"/></symbol>
<symbol name="SMB"><wire x1="-1" y1="1.4" x2="-1" y2="-1.4" width="0.15" layer="94"/><wire x1="-1" y1="0" x2="1" y2="1.4" width="0.15" layer="94"/><wire x1="-1" y1="0" x2="1" y2="-1.4" width="0.15" layer="94"/><wire x1="1" y1="1.4" x2="1" y2="-1.4" width="0.15" layer="94"/><pin name="1" x="-5.08" y="0" visible="pin" length="middle" direction="in" rot="R0"/><pin name="2" x="5.08" y="0" visible="pin" length="middle" direction="out" rot="R180"/></symbol>
<symbol name="SMA"><wire x1="-1" y1="1.4" x2="-1" y2="-1.4" width="0.15" layer="94"/><wire x1="-1" y1="0" x2="1" y2="1.4" width="0.15" layer="94"/><wire x1="-1" y1="0" x2="1" y2="-1.4" width="0.15" layer="94"/><wire x1="1" y1="1.4" x2="1" y2="-1.4" width="0.15" layer="94"/><pin name="1" x="-5.08" y="0" visible="pin" length="middle" direction="in" rot="R0"/><pin name="2" x="5.08" y="0" visible="pin" length="middle" direction="out" rot="R180"/></symbol>
<symbol name="ELEC-8x10"><wire x1="-0.5" y1="-2" x2="-0.5" y2="2" width="0.15" layer="94"/><wire x1="0.5" y1="-2" x2="0.5" y2="2" width="0.15" layer="94"/><wire x1="1.4" y1="2.2" x2="2.2" y2="2.2" width="0.15" layer="94"/><wire x1="1.8" y1="1.8" x2="1.8" y2="2.6" width="0.15" layer="94"/><pin name="1" x="-5.08" y="0" visible="pin" length="middle" direction="in" rot="R0"/><pin name="2" x="5.08" y="0" visible="pin" length="middle" direction="out" rot="R180"/></symbol>
<symbol name="TO-263-5"><wire x1="-6.35" y1="-3.81" x2="6.35" y2="-3.81" width="0.15" layer="94"/><wire x1="6.35" y1="-3.81" x2="6.35" y2="3.81" width="0.15" layer="94"/><wire x1="6.35" y1="3.81" x2="-6.35" y2="3.81" width="0.15" layer="94"/><wire x1="-6.35" y1="3.81" x2="-6.35" y2="-3.81" width="0.15" layer="94"/><pin name="VIN" x="-10.16" y="-1.27" visible="pin" length="middle" direction="in" rot="R0"/><pin name="ON/OFF" x="-10.16" y="1.27" visible="pin" length="middle" direction="in" rot="R0"/><pin name="OUT" x="10.16" y="-1.27" visible="pin" length="middle" direction="out" rot="R180"/><pin name="FB" x="10.16" y="1.27" visible="pin" length="middle" direction="out" rot="R180"/><pin name="GND" x="-1.27" y="-7.62" visible="pin" length="middle" direction="io" rot="R90"/><pin name="TAB" x="1.27" y="-7.62" visible="pin" length="middle" direction="io" rot="R90"/></symbol>
<symbol name="IND-12x12"><wire x1="-1" y1="-2.54" x2="-1" y2="2.54" width="0.15" layer="94"/><wire x1="1" y1="-2.54" x2="1" y2="2.54" width="0.15" layer="94"/><pin name="1" x="-5.08" y="0" visible="pin" length="middle" direction="in" rot="R0"/><pin name="2" x="5.08" y="0" visible="pin" length="middle" direction="out" rot="R180"/></symbol>
<symbol name="SOT-223"><wire x1="-6.35" y1="-3.81" x2="6.35" y2="-3.81" width="0.15" layer="94"/><wire x1="6.35" y1="-3.81" x2="6.35" y2="3.81" width="0.15" layer="94"/><wire x1="6.35" y1="3.81" x2="-6.35" y2="3.81" width="0.15" layer="94"/><wire x1="-6.35" y1="3.81" x2="-6.35" y2="-3.81" width="0.15" layer="94"/><pin name="VIN" x="-10.16" y="0" visible="pin" length="middle" direction="in" rot="R0"/><pin name="VOUT" x="10.16" y="0" visible="pin" length="middle" direction="out" rot="R180"/><pin name="GND" x="-1.27" y="-7.62" visible="pin" length="middle" direction="io" rot="R90"/><pin name="TAB" x="1.27" y="-7.62" visible="pin" length="middle" direction="io" rot="R90"/></symbol>
<symbol name="C0805"><wire x1="-0.5" y1="-2" x2="-0.5" y2="2" width="0.15" layer="94"/><wire x1="0.5" y1="-2" x2="0.5" y2="2" width="0.15" layer="94"/><pin name="1" x="-5.08" y="0" visible="pin" length="middle" direction="in" rot="R0"/><pin name="2" x="5.08" y="0" visible="pin" length="middle" direction="out" rot="R180"/></symbol>
<symbol name="C0603"><wire x1="-0.5" y1="-2" x2="-0.5" y2="2" width="0.15" layer="94"/><wire x1="0.5" y1="-2" x2="0.5" y2="2" width="0.15" layer="94"/><pin name="1" x="-5.08" y="0" visible="pin" length="middle" direction="in" rot="R0"/><pin name="2" x="5.08" y="0" visible="pin" length="middle" direction="out" rot="R180"/></symbol>
<symbol name="LQFP-48"><wire x1="-8.89" y1="-31.75" x2="8.89" y2="-31.75" width="0.15" layer="94"/><wire x1="8.89" y1="-31.75" x2="8.89" y2="31.75" width="0.15" layer="94"/><wire x1="8.89" y1="31.75" x2="-8.89" y2="31.75" width="0.15" layer="94"/><wire x1="-8.89" y1="31.75" x2="-8.89" y2="-31.75" width="0.15" layer="94"/><pin name="VBAT" x="-12.7" y="-29.21" visible="pin" length="middle" direction="in" rot="R0"/><pin name="PC13" x="-12.7" y="-26.67" visible="pin" length="middle" direction="in" rot="R0"/><pin name="PC14" x="-12.7" y="-24.13" visible="pin" length="middle" direction="in" rot="R0"/><pin name="PC15" x="-12.7" y="-21.59" visible="pin" length="middle" direction="in" rot="R0"/><pin name="PD0/OSC_IN" x="-12.7" y="-19.05" visible="pin" length="middle" direction="in" rot="R0"/><pin name="PD1/OSC_OUT" x="-12.7" y="-16.51" visible="pin" length="middle" direction="in" rot="R0"/><pin name="NRST" x="-12.7" y="-13.97" visible="pin" length="middle" direction="in" rot="R0"/><pin name="VSSA" x="-12.7" y="-11.43" visible="pin" length="middle" direction="in" rot="R0"/><pin name="VDDA" x="-12.7" y="-8.89" visible="pin" length="middle" direction="in" rot="R0"/><pin name="PA0" x="-12.7" y="-6.35" visible="pin" length="middle" direction="in" rot="R0"/><pin name="PA1" x="-12.7" y="-3.81" visible="pin" length="middle" direction="in" rot="R0"/><pin name="PA2" x="-12.7" y="-1.27" visible="pin" length="middle" direction="in" rot="R0"/><pin name="PA3" x="-12.7" y="1.27" visible="pin" length="middle" direction="in" rot="R0"/><pin name="PA4" x="-12.7" y="3.81" visible="pin" length="middle" direction="in" rot="R0"/><pin name="PA5" x="-12.7" y="6.35" visible="pin" length="middle" direction="in" rot="R0"/><pin name="PA6" x="-12.7" y="8.89" visible="pin" length="middle" direction="in" rot="R0"/><pin name="PA7" x="-12.7" y="11.43" visible="pin" length="middle" direction="in" rot="R0"/><pin name="PB0" x="-12.7" y="13.97" visible="pin" length="middle" direction="in" rot="R0"/><pin name="PB1" x="-12.7" y="16.51" visible="pin" length="middle" direction="in" rot="R0"/><pin name="PB2" x="-12.7" y="19.05" visible="pin" length="middle" direction="in" rot="R0"/><pin name="PB10" x="-12.7" y="21.59" visible="pin" length="middle" direction="in" rot="R0"/><pin name="PB11" x="-12.7" y="24.13" visible="pin" length="middle" direction="in" rot="R0"/><pin name="VSS" x="-12.7" y="26.67" visible="pin" length="middle" direction="in" rot="R0"/><pin name="VDD" x="-12.7" y="29.21" visible="pin" length="middle" direction="in" rot="R0"/><pin name="PB12" x="12.7" y="-29.21" visible="pin" length="middle" direction="out" rot="R180"/><pin name="PB13" x="12.7" y="-26.67" visible="pin" length="middle" direction="out" rot="R180"/><pin name="PB14" x="12.7" y="-24.13" visible="pin" length="middle" direction="out" rot="R180"/><pin name="PB15" x="12.7" y="-21.59" visible="pin" length="middle" direction="out" rot="R180"/><pin name="PA8" x="12.7" y="-19.05" visible="pin" length="middle" direction="out" rot="R180"/><pin name="PA9" x="12.7" y="-16.51" visible="pin" length="middle" direction="out" rot="R180"/><pin name="PA10" x="12.7" y="-13.97" visible="pin" length="middle" direction="out" rot="R180"/><pin name="PA11" x="12.7" y="-11.43" visible="pin" length="middle" direction="out" rot="R180"/><pin name="PA12" x="12.7" y="-8.89" visible="pin" length="middle" direction="out" rot="R180"/><pin name="PA13" x="12.7" y="-6.35" visible="pin" length="middle" direction="out" rot="R180"/><pin name="VSS" x="12.7" y="-3.81" visible="pin" length="middle" direction="out" rot="R180"/><pin name="VDD" x="12.7" y="-1.27" visible="pin" length="middle" direction="out" rot="R180"/><pin name="PA14" x="12.7" y="1.27" visible="pin" length="middle" direction="out" rot="R180"/><pin name="PA15" x="12.7" y="3.81" visible="pin" length="middle" direction="out" rot="R180"/><pin name="PB3" x="12.7" y="6.35" visible="pin" length="middle" direction="out" rot="R180"/><pin name="PB4" x="12.7" y="8.89" visible="pin" length="middle" direction="out" rot="R180"/><pin name="PB5" x="12.7" y="11.43" visible="pin" length="middle" direction="out" rot="R180"/><pin name="PB6" x="12.7" y="13.97" visible="pin" length="middle" direction="out" rot="R180"/><pin name="PB7" x="12.7" y="16.51" visible="pin" length="middle" direction="out" rot="R180"/><pin name="BOOT0" x="12.7" y="19.05" visible="pin" length="middle" direction="out" rot="R180"/><pin name="PB8" x="12.7" y="21.59" visible="pin" length="middle" direction="out" rot="R180"/><pin name="PB9" x="12.7" y="24.13" visible="pin" length="middle" direction="out" rot="R180"/><pin name="VSS" x="12.7" y="26.67" visible="pin" length="middle" direction="out" rot="R180"/><pin name="VDD" x="12.7" y="29.21" visible="pin" length="middle" direction="out" rot="R180"/></symbol>
<symbol name="XTAL-3225"><wire x1="-6.35" y1="-3.81" x2="6.35" y2="-3.81" width="0.15" layer="94"/><wire x1="6.35" y1="-3.81" x2="6.35" y2="3.81" width="0.15" layer="94"/><wire x1="6.35" y1="3.81" x2="-6.35" y2="3.81" width="0.15" layer="94"/><wire x1="-6.35" y1="3.81" x2="-6.35" y2="-3.81" width="0.15" layer="94"/><pin name="X1" x="-10.16" y="0" visible="pin" length="middle" direction="in" rot="R0"/><pin name="X2" x="10.16" y="0" visible="pin" length="middle" direction="out" rot="R180"/><pin name="GND1" x="0" y="-7.62" visible="pin" length="middle" direction="io" rot="R90"/><pin name="GND2" x="0" y="7.62" visible="pin" length="middle" direction="io" rot="R270"/></symbol>
<symbol name="R0603"><wire x1="-1" y1="-2.54" x2="-1" y2="2.54" width="0.15" layer="94"/><wire x1="-1" y1="2.54" x2="1" y2="2.54" width="0.15" layer="94"/><wire x1="1" y1="2.54" x2="1" y2="-2.54" width="0.15" layer="94"/><wire x1="1" y1="-2.54" x2="-1" y2="-2.54" width="0.15" layer="94"/><pin name="1" x="-5.08" y="0" visible="pin" length="middle" direction="in" rot="R0"/><pin name="2" x="5.08" y="0" visible="pin" length="middle" direction="out" rot="R180"/></symbol>
<symbol name="TACT-4.5"><wire x1="-2.5" y1="0" x2="-0.8" y2="0" width="0.15" layer="94"/><wire x1="0.8" y1="0" x2="2.5" y2="0" width="0.15" layer="94"/><wire x1="-0.8" y1="0" x2="1.6" y2="2" width="0.15" layer="94"/><pin name="1" x="-5.08" y="0" visible="pin" length="middle" direction="in" rot="R0"/><pin name="2" x="5.08" y="0" visible="pin" length="middle" direction="out" rot="R180"/></symbol>
<symbol name="HDR-1x3"><wire x1="-6.35" y1="-5.08" x2="6.35" y2="-5.08" width="0.15" layer="94"/><wire x1="6.35" y1="-5.08" x2="6.35" y2="5.08" width="0.15" layer="94"/><wire x1="6.35" y1="5.08" x2="-6.35" y2="5.08" width="0.15" layer="94"/><wire x1="-6.35" y1="5.08" x2="-6.35" y2="-5.08" width="0.15" layer="94"/><pin name="GND" x="-10.16" y="-2.54" visible="pin" length="middle" direction="in" rot="R0"/><pin name="BOOT0" x="-10.16" y="0" visible="pin" length="middle" direction="in" rot="R0"/><pin name="3V3" x="-10.16" y="2.54" visible="pin" length="middle" direction="in" rot="R0"/></symbol>
<symbol name="HDR-1x4"><wire x1="-6.35" y1="-6.35" x2="6.35" y2="-6.35" width="0.15" layer="94"/><wire x1="6.35" y1="-6.35" x2="6.35" y2="6.35" width="0.15" layer="94"/><wire x1="6.35" y1="6.35" x2="-6.35" y2="6.35" width="0.15" layer="94"/><wire x1="-6.35" y1="6.35" x2="-6.35" y2="-6.35" width="0.15" layer="94"/><pin name="3V3" x="-10.16" y="-3.81" visible="pin" length="middle" direction="in" rot="R0"/><pin name="SWDIO" x="-10.16" y="-1.27" visible="pin" length="middle" direction="in" rot="R0"/><pin name="SWCLK" x="-10.16" y="1.27" visible="pin" length="middle" direction="in" rot="R0"/><pin name="GND" x="-10.16" y="3.81" visible="pin" length="middle" direction="in" rot="R0"/></symbol>
<symbol name="LGA-16"><wire x1="-7.62" y1="-21.59" x2="7.62" y2="-21.59" width="0.15" layer="94"/><wire x1="7.62" y1="-21.59" x2="7.62" y2="21.59" width="0.15" layer="94"/><wire x1="7.62" y1="21.59" x2="-7.62" y2="21.59" width="0.15" layer="94"/><wire x1="-7.62" y1="21.59" x2="-7.62" y2="-21.59" width="0.15" layer="94"/><pin name="Vdd_IO" x="-11.43" y="-19.05" visible="pin" length="middle" direction="in" rot="R0"/><pin name="NC" x="-11.43" y="-16.51" visible="pin" length="middle" direction="in" rot="R0"/><pin name="NC" x="-11.43" y="-13.97" visible="pin" length="middle" direction="in" rot="R0"/><pin name="SCL/SPC" x="-11.43" y="-11.43" visible="pin" length="middle" direction="in" rot="R0"/><pin name="GND" x="-11.43" y="-8.89" visible="pin" length="middle" direction="in" rot="R0"/><pin name="SDA/SDI" x="-11.43" y="-6.35" visible="pin" length="middle" direction="in" rot="R0"/><pin name="SDO/SA0" x="-11.43" y="-3.81" visible="pin" length="middle" direction="in" rot="R0"/><pin name="CS" x="-11.43" y="-1.27" visible="pin" length="middle" direction="in" rot="R0"/><pin name="INT2" x="-11.43" y="1.27" visible="pin" length="middle" direction="in" rot="R0"/><pin name="RES" x="-11.43" y="3.81" visible="pin" length="middle" direction="in" rot="R0"/><pin name="INT1" x="-11.43" y="6.35" visible="pin" length="middle" direction="in" rot="R0"/><pin name="GND" x="-11.43" y="8.89" visible="pin" length="middle" direction="in" rot="R0"/><pin name="ADC3" x="-11.43" y="11.43" visible="pin" length="middle" direction="in" rot="R0"/><pin name="Vdd" x="-11.43" y="13.97" visible="pin" length="middle" direction="in" rot="R0"/><pin name="ADC2" x="-11.43" y="16.51" visible="pin" length="middle" direction="in" rot="R0"/><pin name="ADC1" x="-11.43" y="19.05" visible="pin" length="middle" direction="in" rot="R0"/></symbol>
<symbol name="SOIC-8"><wire x1="-6.35" y1="-6.35" x2="6.35" y2="-6.35" width="0.15" layer="94"/><wire x1="6.35" y1="-6.35" x2="6.35" y2="6.35" width="0.15" layer="94"/><wire x1="6.35" y1="6.35" x2="-6.35" y2="6.35" width="0.15" layer="94"/><wire x1="-6.35" y1="6.35" x2="-6.35" y2="-6.35" width="0.15" layer="94"/><pin name="RO" x="-10.16" y="-3.81" visible="pin" length="middle" direction="in" rot="R0"/><pin name="RE#" x="-10.16" y="-1.27" visible="pin" length="middle" direction="in" rot="R0"/><pin name="DE" x="-10.16" y="1.27" visible="pin" length="middle" direction="in" rot="R0"/><pin name="DI" x="-10.16" y="3.81" visible="pin" length="middle" direction="in" rot="R0"/><pin name="A" x="10.16" y="-1.27" visible="pin" length="middle" direction="out" rot="R180"/><pin name="B" x="10.16" y="1.27" visible="pin" length="middle" direction="out" rot="R180"/><pin name="GND" x="0" y="-10.16" visible="pin" length="middle" direction="io" rot="R90"/><pin name="VCC" x="0" y="10.16" visible="pin" length="middle" direction="io" rot="R270"/></symbol>
<symbol name="SOT-23"><wire x1="-6.35" y1="-3.81" x2="6.35" y2="-3.81" width="0.15" layer="94"/><wire x1="6.35" y1="-3.81" x2="6.35" y2="3.81" width="0.15" layer="94"/><wire x1="6.35" y1="3.81" x2="-6.35" y2="3.81" width="0.15" layer="94"/><wire x1="-6.35" y1="3.81" x2="-6.35" y2="-3.81" width="0.15" layer="94"/><pin name="IO1" x="-10.16" y="-1.27" visible="pin" length="middle" direction="in" rot="R0"/><pin name="IO2" x="-10.16" y="1.27" visible="pin" length="middle" direction="in" rot="R0"/><pin name="GND" x="0" y="-7.62" visible="pin" length="middle" direction="io" rot="R90"/></symbol>
<symbol name="HDR-1x2"><wire x1="-6.35" y1="-3.81" x2="6.35" y2="-3.81" width="0.15" layer="94"/><wire x1="6.35" y1="-3.81" x2="6.35" y2="3.81" width="0.15" layer="94"/><wire x1="6.35" y1="3.81" x2="-6.35" y2="3.81" width="0.15" layer="94"/><wire x1="-6.35" y1="3.81" x2="-6.35" y2="-3.81" width="0.15" layer="94"/><pin name="A" x="-10.16" y="-1.27" visible="pin" length="middle" direction="in" rot="R0"/><pin name="R" x="-10.16" y="1.27" visible="pin" length="middle" direction="in" rot="R0"/></symbol>
<symbol name="TERM-3"><wire x1="-6.35" y1="-5.08" x2="6.35" y2="-5.08" width="0.15" layer="94"/><wire x1="6.35" y1="-5.08" x2="6.35" y2="5.08" width="0.15" layer="94"/><wire x1="6.35" y1="5.08" x2="-6.35" y2="5.08" width="0.15" layer="94"/><wire x1="-6.35" y1="5.08" x2="-6.35" y2="-5.08" width="0.15" layer="94"/><pin name="A" x="-10.16" y="-2.54" visible="pin" length="middle" direction="in" rot="R0"/><pin name="B" x="-10.16" y="0" visible="pin" length="middle" direction="in" rot="R0"/><pin name="GND" x="-10.16" y="2.54" visible="pin" length="middle" direction="in" rot="R0"/></symbol>
<symbol name="HDR-2x4"><wire x1="-6.35" y1="-11.43" x2="6.35" y2="-11.43" width="0.15" layer="94"/><wire x1="6.35" y1="-11.43" x2="6.35" y2="11.43" width="0.15" layer="94"/><wire x1="6.35" y1="11.43" x2="-6.35" y2="11.43" width="0.15" layer="94"/><wire x1="-6.35" y1="11.43" x2="-6.35" y2="-11.43" width="0.15" layer="94"/><pin name="A0" x="-10.16" y="-8.89" visible="pin" length="middle" direction="in" rot="R0"/><pin name="G" x="-10.16" y="-6.35" visible="pin" length="middle" direction="in" rot="R0"/><pin name="A1" x="-10.16" y="-3.81" visible="pin" length="middle" direction="in" rot="R0"/><pin name="G" x="-10.16" y="-1.27" visible="pin" length="middle" direction="in" rot="R0"/><pin name="A2" x="-10.16" y="1.27" visible="pin" length="middle" direction="in" rot="R0"/><pin name="G" x="-10.16" y="3.81" visible="pin" length="middle" direction="in" rot="R0"/><pin name="A3" x="-10.16" y="6.35" visible="pin" length="middle" direction="in" rot="R0"/><pin name="G" x="-10.16" y="8.89" visible="pin" length="middle" direction="in" rot="R0"/></symbol>
<symbol name="LED0805"><wire x1="-1" y1="1.4" x2="-1" y2="-1.4" width="0.15" layer="94"/><wire x1="-1" y1="0" x2="1" y2="1.4" width="0.15" layer="94"/><wire x1="-1" y1="0" x2="1" y2="-1.4" width="0.15" layer="94"/><wire x1="1" y1="1.4" x2="1" y2="-1.4" width="0.15" layer="94"/><wire x1="1.3" y1="1.7" x2="2.3" y2="2.7" width="0.15" layer="94"/><wire x1="1.8" y1="2.7" x2="2.3" y2="2.7" width="0.15" layer="94"/><wire x1="2.3" y1="2.7" x2="2.3" y2="2.2" width="0.15" layer="94"/><pin name="1" x="-5.08" y="0" visible="pin" length="middle" direction="in" rot="R0"/><pin name="2" x="5.08" y="0" visible="pin" length="middle" direction="out" rot="R180"/></symbol>
</symbols><devicesets>
<deviceset name="TERM-2" prefix="J" uservalue="yes"><gates><gate name="G$1" symbol="TERM-2" x="0" y="0"/></gates><devices><device name="" package="TERM-2"><connects></connects><technologies><technology name=""/></technologies></device></devices></deviceset>
<deviceset name="R0805" prefix="F" uservalue="yes"><gates><gate name="G$1" symbol="R0805" x="0" y="0"/></gates><devices><device name="" package="R0805"><connects><connect gate="G$1" pin="1" pad="1"/><connect gate="G$1" pin="2" pad="2"/></connects><technologies><technology name=""/></technologies></device></devices></deviceset>
<deviceset name="SMB" prefix="D" uservalue="yes"><gates><gate name="G$1" symbol="SMB" x="0" y="0"/></gates><devices><device name="" package="SMB"><connects><connect gate="G$1" pin="1" pad="1"/><connect gate="G$1" pin="2" pad="2"/></connects><technologies><technology name=""/></technologies></device></devices></deviceset>
<deviceset name="SMA" prefix="D" uservalue="yes"><gates><gate name="G$1" symbol="SMA" x="0" y="0"/></gates><devices><device name="" package="SMA"><connects><connect gate="G$1" pin="1" pad="1"/><connect gate="G$1" pin="2" pad="2"/></connects><technologies><technology name=""/></technologies></device></devices></deviceset>
<deviceset name="ELEC-8x10" prefix="C" uservalue="yes"><gates><gate name="G$1" symbol="ELEC-8x10" x="0" y="0"/></gates><devices><device name="" package="ELEC-8x10"><connects><connect gate="G$1" pin="1" pad="1"/><connect gate="G$1" pin="2" pad="2"/></connects><technologies><technology name=""/></technologies></device></devices></deviceset>
<deviceset name="TO-263-5" prefix="U" uservalue="yes"><gates><gate name="G$1" symbol="TO-263-5" x="0" y="0"/></gates><devices><device name="" package="TO-263-5"><connects><connect gate="G$1" pin="1" pad="1"/><connect gate="G$1" pin="2" pad="2"/><connect gate="G$1" pin="3" pad="3"/><connect gate="G$1" pin="4" pad="4"/><connect gate="G$1" pin="5" pad="5"/><connect gate="G$1" pin="6" pad="6"/></connects><technologies><technology name=""/></technologies></device></devices></deviceset>
<deviceset name="IND-12x12" prefix="L" uservalue="yes"><gates><gate name="G$1" symbol="IND-12x12" x="0" y="0"/></gates><devices><device name="" package="IND-12x12"><connects><connect gate="G$1" pin="1" pad="1"/><connect gate="G$1" pin="2" pad="2"/></connects><technologies><technology name=""/></technologies></device></devices></deviceset>
<deviceset name="SOT-223" prefix="U" uservalue="yes"><gates><gate name="G$1" symbol="SOT-223" x="0" y="0"/></gates><devices><device name="" package="SOT-223"><connects><connect gate="G$1" pin="1" pad="1"/><connect gate="G$1" pin="2" pad="2"/><connect gate="G$1" pin="3" pad="3"/><connect gate="G$1" pin="4" pad="4"/></connects><technologies><technology name=""/></technologies></device></devices></deviceset>
<deviceset name="C0805" prefix="C" uservalue="yes"><gates><gate name="G$1" symbol="C0805" x="0" y="0"/></gates><devices><device name="" package="C0805"><connects><connect gate="G$1" pin="1" pad="1"/><connect gate="G$1" pin="2" pad="2"/></connects><technologies><technology name=""/></technologies></device></devices></deviceset>
<deviceset name="C0603" prefix="C" uservalue="yes"><gates><gate name="G$1" symbol="C0603" x="0" y="0"/></gates><devices><device name="" package="C0603"><connects><connect gate="G$1" pin="1" pad="1"/><connect gate="G$1" pin="2" pad="2"/></connects><technologies><technology name=""/></technologies></device></devices></deviceset>
<deviceset name="LQFP-48" prefix="U" uservalue="yes"><gates><gate name="G$1" symbol="LQFP-48" x="0" y="0"/></gates><devices><device name="" package="LQFP-48"><connects><connect gate="G$1" pin="1" pad="1"/><connect gate="G$1" pin="2" pad="2"/><connect gate="G$1" pin="3" pad="3"/><connect gate="G$1" pin="4" pad="4"/><connect gate="G$1" pin="5" pad="5"/><connect gate="G$1" pin="6" pad="6"/><connect gate="G$1" pin="7" pad="7"/><connect gate="G$1" pin="8" pad="8"/><connect gate="G$1" pin="9" pad="9"/><connect gate="G$1" pin="10" pad="10"/><connect gate="G$1" pin="11" pad="11"/><connect gate="G$1" pin="12" pad="12"/><connect gate="G$1" pin="13" pad="13"/><connect gate="G$1" pin="14" pad="14"/><connect gate="G$1" pin="15" pad="15"/><connect gate="G$1" pin="16" pad="16"/><connect gate="G$1" pin="17" pad="17"/><connect gate="G$1" pin="18" pad="18"/><connect gate="G$1" pin="19" pad="19"/><connect gate="G$1" pin="20" pad="20"/><connect gate="G$1" pin="21" pad="21"/><connect gate="G$1" pin="22" pad="22"/><connect gate="G$1" pin="23" pad="23"/><connect gate="G$1" pin="24" pad="24"/><connect gate="G$1" pin="25" pad="25"/><connect gate="G$1" pin="26" pad="26"/><connect gate="G$1" pin="27" pad="27"/><connect gate="G$1" pin="28" pad="28"/><connect gate="G$1" pin="29" pad="29"/><connect gate="G$1" pin="30" pad="30"/><connect gate="G$1" pin="31" pad="31"/><connect gate="G$1" pin="32" pad="32"/><connect gate="G$1" pin="33" pad="33"/><connect gate="G$1" pin="34" pad="34"/><connect gate="G$1" pin="35" pad="35"/><connect gate="G$1" pin="36" pad="36"/><connect gate="G$1" pin="37" pad="37"/><connect gate="G$1" pin="38" pad="38"/><connect gate="G$1" pin="39" pad="39"/><connect gate="G$1" pin="40" pad="40"/><connect gate="G$1" pin="41" pad="41"/><connect gate="G$1" pin="42" pad="42"/><connect gate="G$1" pin="43" pad="43"/><connect gate="G$1" pin="44" pad="44"/><connect gate="G$1" pin="45" pad="45"/><connect gate="G$1" pin="46" pad="46"/><connect gate="G$1" pin="47" pad="47"/><connect gate="G$1" pin="48" pad="48"/></connects><technologies><technology name=""/></technologies></device></devices></deviceset>
<deviceset name="XTAL-3225" prefix="Y" uservalue="yes"><gates><gate name="G$1" symbol="XTAL-3225" x="0" y="0"/></gates><devices><device name="" package="XTAL-3225"><connects><connect gate="G$1" pin="1" pad="1"/><connect gate="G$1" pin="2" pad="2"/><connect gate="G$1" pin="3" pad="3"/><connect gate="G$1" pin="4" pad="4"/></connects><technologies><technology name=""/></technologies></device></devices></deviceset>
<deviceset name="R0603" prefix="R" uservalue="yes"><gates><gate name="G$1" symbol="R0603" x="0" y="0"/></gates><devices><device name="" package="R0603"><connects><connect gate="G$1" pin="1" pad="1"/><connect gate="G$1" pin="2" pad="2"/></connects><technologies><technology name=""/></technologies></device></devices></deviceset>
<deviceset name="TACT-4.5" prefix="SW" uservalue="yes"><gates><gate name="G$1" symbol="TACT-4.5" x="0" y="0"/></gates><devices><device name="" package="TACT-4.5"><connects><connect gate="G$1" pin="1" pad="1"/><connect gate="G$1" pin="2" pad="2"/></connects><technologies><technology name=""/></technologies></device></devices></deviceset>
<deviceset name="HDR-1x3" prefix="JP" uservalue="yes"><gates><gate name="G$1" symbol="HDR-1x3" x="0" y="0"/></gates><devices><device name="" package="HDR-1x3"><connects><connect gate="G$1" pin="1" pad="1"/><connect gate="G$1" pin="2" pad="2"/><connect gate="G$1" pin="3" pad="3"/></connects><technologies><technology name=""/></technologies></device></devices></deviceset>
<deviceset name="HDR-1x4" prefix="J" uservalue="yes"><gates><gate name="G$1" symbol="HDR-1x4" x="0" y="0"/></gates><devices><device name="" package="HDR-1x4"><connects><connect gate="G$1" pin="1" pad="1"/><connect gate="G$1" pin="2" pad="2"/><connect gate="G$1" pin="3" pad="3"/><connect gate="G$1" pin="4" pad="4"/></connects><technologies><technology name=""/></technologies></device></devices></deviceset>
<deviceset name="LGA-16" prefix="U" uservalue="yes"><gates><gate name="G$1" symbol="LGA-16" x="0" y="0"/></gates><devices><device name="" package="LGA-16"><connects><connect gate="G$1" pin="1" pad="1"/><connect gate="G$1" pin="2" pad="2"/><connect gate="G$1" pin="3" pad="3"/><connect gate="G$1" pin="4" pad="4"/><connect gate="G$1" pin="5" pad="5"/><connect gate="G$1" pin="6" pad="6"/><connect gate="G$1" pin="7" pad="7"/><connect gate="G$1" pin="8" pad="8"/><connect gate="G$1" pin="9" pad="9"/><connect gate="G$1" pin="10" pad="10"/><connect gate="G$1" pin="11" pad="11"/><connect gate="G$1" pin="12" pad="12"/><connect gate="G$1" pin="13" pad="13"/><connect gate="G$1" pin="14" pad="14"/><connect gate="G$1" pin="15" pad="15"/><connect gate="G$1" pin="16" pad="16"/></connects><technologies><technology name=""/></technologies></device></devices></deviceset>
<deviceset name="SOIC-8" prefix="U" uservalue="yes"><gates><gate name="G$1" symbol="SOIC-8" x="0" y="0"/></gates><devices><device name="" package="SOIC-8"><connects><connect gate="G$1" pin="1" pad="1"/><connect gate="G$1" pin="2" pad="2"/><connect gate="G$1" pin="3" pad="3"/><connect gate="G$1" pin="4" pad="4"/><connect gate="G$1" pin="5" pad="5"/><connect gate="G$1" pin="6" pad="6"/><connect gate="G$1" pin="7" pad="7"/><connect gate="G$1" pin="8" pad="8"/></connects><technologies><technology name=""/></technologies></device></devices></deviceset>
<deviceset name="SOT-23" prefix="D" uservalue="yes"><gates><gate name="G$1" symbol="SOT-23" x="0" y="0"/></gates><devices><device name="" package="SOT-23"><connects><connect gate="G$1" pin="1" pad="1"/><connect gate="G$1" pin="2" pad="2"/><connect gate="G$1" pin="3" pad="3"/></connects><technologies><technology name=""/></technologies></device></devices></deviceset>
<deviceset name="HDR-1x2" prefix="JP" uservalue="yes"><gates><gate name="G$1" symbol="HDR-1x2" x="0" y="0"/></gates><devices><device name="" package="HDR-1x2"><connects><connect gate="G$1" pin="1" pad="1"/><connect gate="G$1" pin="2" pad="2"/></connects><technologies><technology name=""/></technologies></device></devices></deviceset>
<deviceset name="TERM-3" prefix="J" uservalue="yes"><gates><gate name="G$1" symbol="TERM-3" x="0" y="0"/></gates><devices><device name="" package="TERM-3"><connects><connect gate="G$1" pin="1" pad="1"/><connect gate="G$1" pin="2" pad="2"/><connect gate="G$1" pin="3" pad="3"/></connects><technologies><technology name=""/></technologies></device></devices></deviceset>
<deviceset name="HDR-2x4" prefix="SW" uservalue="yes"><gates><gate name="G$1" symbol="HDR-2x4" x="0" y="0"/></gates><devices><device name="" package="HDR-2x4"><connects><connect gate="G$1" pin="1" pad="1"/><connect gate="G$1" pin="2" pad="2"/><connect gate="G$1" pin="3" pad="3"/><connect gate="G$1" pin="4" pad="4"/><connect gate="G$1" pin="5" pad="5"/><connect gate="G$1" pin="6" pad="6"/><connect gate="G$1" pin="7" pad="7"/><connect gate="G$1" pin="8" pad="8"/></connects><technologies><technology name=""/></technologies></device></devices></deviceset>
<deviceset name="LED0805" prefix="D" uservalue="yes"><gates><gate name="G$1" symbol="LED0805" x="0" y="0"/></gates><devices><device name="" package="LED0805"><connects><connect gate="G$1" pin="1" pad="1"/><connect gate="G$1" pin="2" pad="2"/></connects><technologies><technology name=""/></technologies></device></devices></deviceset>
</devicesets></library></libraries>
<parts>
<part name="J1" library="bbt" deviceset="TERM-2" device="" value="24V IN"/>
<part name="F1" library="bbt" deviceset="R0805" device="" value="0.5A polyfuse"/>
<part name="D1" library="bbt" deviceset="SMB" device="" value="SMBJ33A"/>
<part name="D2" library="bbt" deviceset="SMA" device="" value="SS54"/>
<part name="C1" library="bbt" deviceset="ELEC-8x10" device="" value="220uF/35V"/>
<part name="U1" library="bbt" deviceset="TO-263-5" device="" value="LM2596S-5.0"/>
<part name="D3" library="bbt" deviceset="SMA" device="" value="SS34"/>
<part name="L1" library="bbt" deviceset="IND-12x12" device="" value="33uH"/>
<part name="C2" library="bbt" deviceset="ELEC-8x10" device="" value="220uF/10V"/>
<part name="U2" library="bbt" deviceset="SOT-223" device="" value="AMS1117-3.3"/>
<part name="C3" library="bbt" deviceset="C0805" device="" value="10uF"/>
<part name="C4" library="bbt" deviceset="C0805" device="" value="22uF"/>
<part name="C5" library="bbt" deviceset="C0603" device="" value="100nF"/>
<part name="C6" library="bbt" deviceset="C0603" device="" value="100nF"/>
<part name="U3" library="bbt" deviceset="LQFP-48" device="" value="STM32F103C8T6"/>
<part name="Y1" library="bbt" deviceset="XTAL-3225" device="" value="8MHz"/>
<part name="C7" library="bbt" deviceset="C0603" device="" value="20pF"/>
<part name="C8" library="bbt" deviceset="C0603" device="" value="20pF"/>
<part name="C9" library="bbt" deviceset="C0603" device="" value="100nF"/>
<part name="C10" library="bbt" deviceset="C0603" device="" value="100nF"/>
<part name="C11" library="bbt" deviceset="C0603" device="" value="100nF"/>
<part name="C12" library="bbt" deviceset="C0603" device="" value="100nF"/>
<part name="C13" library="bbt" deviceset="C0603" device="" value="100nF"/>
<part name="C14" library="bbt" deviceset="C0805" device="" value="4.7uF"/>
<part name="R1" library="bbt" deviceset="R0603" device="" value="10k"/>
<part name="C15" library="bbt" deviceset="C0603" device="" value="100nF"/>
<part name="SW1" library="bbt" deviceset="TACT-4.5" device="" value="RESET"/>
<part name="JP1" library="bbt" deviceset="HDR-1x3" device="" value="BOOT0"/>
<part name="R2" library="bbt" deviceset="R0603" device="" value="10k"/>
<part name="R3" library="bbt" deviceset="R0603" device="" value="10k"/>
<part name="J2" library="bbt" deviceset="HDR-1x4" device="" value="SWD"/>
<part name="R4" library="bbt" deviceset="R0603" device="" value="10R"/>
<part name="C16" library="bbt" deviceset="C0603" device="" value="100nF"/>
<part name="C17" library="bbt" deviceset="C0805" device="" value="1uF"/>
<part name="U4" library="bbt" deviceset="LGA-16" device="" value="LIS3DH"/>
<part name="C18" library="bbt" deviceset="C0603" device="" value="100nF"/>
<part name="C19" library="bbt" deviceset="C0603" device="" value="100nF"/>
<part name="R5" library="bbt" deviceset="R0603" device="" value="4.7k"/>
<part name="R6" library="bbt" deviceset="R0603" device="" value="4.7k"/>
<part name="U5" library="bbt" deviceset="SOIC-8" device="" value="SP3485EN"/>
<part name="D4" library="bbt" deviceset="SOT-23" device="" value="SM712"/>
<part name="R7" library="bbt" deviceset="R0603" device="" value="120R"/>
<part name="JP2" library="bbt" deviceset="HDR-1x2" device="" value="TERM"/>
<part name="R8" library="bbt" deviceset="R0603" device="" value="560R"/>
<part name="R9" library="bbt" deviceset="R0603" device="" value="560R"/>
<part name="C20" library="bbt" deviceset="C0603" device="" value="100nF"/>
<part name="J3" library="bbt" deviceset="TERM-3" device="" value="RS485"/>
<part name="J4" library="bbt" deviceset="HDR-1x4" device="" value="UART"/>
<part name="SW2" library="bbt" deviceset="HDR-2x4" device="" value="ADDR"/>
<part name="R10" library="bbt" deviceset="R0603" device="" value="10k"/>
<part name="R11" library="bbt" deviceset="R0603" device="" value="10k"/>
<part name="R12" library="bbt" deviceset="R0603" device="" value="10k"/>
<part name="R13" library="bbt" deviceset="R0603" device="" value="10k"/>
<part name="R14" library="bbt" deviceset="R0603" device="" value="1k"/>
<part name="D5" library="bbt" deviceset="LED0805" device="" value="PWR green"/>
<part name="R15" library="bbt" deviceset="R0603" device="" value="1k"/>
<part name="D6" library="bbt" deviceset="LED0805" device="" value="STAT amber"/>
<part name="R16" library="bbt" deviceset="R0603" device="" value="1k"/>
<part name="D7" library="bbt" deviceset="LED0805" device="" value="TX red"/>
</parts>
<sheets><sheet><plain>
<text x="10" y="5" size="2.54" layer="94">BB-RT Industrial Sensor Node v2</text>
</plain><instances>
<instance part="U3" gate="G$1" x="46.24" y="363.25" rot="R0"/>
<instance part="Y1" gate="G$1" x="109.305" y="363.25" rot="R0"/>
<instance part="C7" gate="G$1" x="158.905" y="363.25" rot="R0"/>
<instance part="C8" gate="G$1" x="201.03" y="363.25" rot="R0"/>
<instance part="C9" gate="G$1" x="242.005" y="363.25" rot="R0"/>
<instance part="C10" gate="G$1" x="31.625" y="316.5" rot="R0"/>
<instance part="C11" gate="G$1" x="70.875" y="316.5" rot="R0"/>
<instance part="C12" gate="G$1" x="110.125" y="316.5" rot="R0"/>
<instance part="C13" gate="G$1" x="149.375" y="316.5" rot="R0"/>
<instance part="C14" gate="G$1" x="188.625" y="316.5" rot="R0"/>
<instance part="R1" gate="G$1" x="228.85" y="316.5" rot="R0"/>
<instance part="C15" gate="G$1" x="269.075" y="316.5" rot="R0"/>
<instance part="SW1" gate="G$1" x="33.525" y="295.15" rot="R0"/>
<instance part="JP1" gate="G$1" x="79.85" y="295.15" rot="R0"/>
<instance part="R2" gate="G$1" x="125.25" y="295.15" rot="R0"/>
<instance part="R3" gate="G$1" x="166.45" y="295.15" rot="R0"/>
<instance part="J2" gate="G$1" x="211.85" y="295.15" rot="R0"/>
<instance part="R4" gate="G$1" x="257.25" y="295.15" rot="R0"/>
<instance part="C16" gate="G$1" x="31.625" y="273.8" rot="R0"/>
<instance part="C17" gate="G$1" x="70.875" y="273.8" rot="R0"/>
<instance part="J1" gate="G$1" x="34.5" y="231.99" rot="R0"/>
<instance part="F1" gate="G$1" x="77.6" y="231.99" rot="R0"/>
<instance part="D1" gate="G$1" x="118.8" y="231.99" rot="R0"/>
<instance part="D2" gate="G$1" x="161.15" y="231.99" rot="R0"/>
<instance part="C1" gate="G$1" x="203.1" y="231.99" rot="R0"/>
<instance part="U1" gate="G$1" x="251.55" y="231.99" rot="R0"/>
<instance part="D3" gate="G$1" x="33.75" y="213.18" rot="R0"/>
<instance part="L1" gate="G$1" x="76.675" y="213.18" rot="R0"/>
<instance part="C2" gate="G$1" x="116.325" y="213.18" rot="R0"/>
<instance part="C3" gate="G$1" x="153.275" y="213.18" rot="R0"/>
<instance part="C5" gate="G$1" x="190.225" y="213.18" rot="R0"/>
<instance part="U2" gate="G$1" x="37.95" y="171.37" rot="R0"/>
<instance part="C4" gate="G$1" x="83.525" y="171.37" rot="R0"/>
<instance part="C6" gate="G$1" x="122.775" y="171.37" rot="R0"/>
<instance part="U4" gate="G$1" x="331.945" y="373.41" rot="R0"/>
<instance part="C18" gate="G$1" x="380.515" y="373.41" rot="R0"/>
<instance part="C19" gate="G$1" x="419.765" y="373.41" rot="R0"/>
<instance part="R5" gate="G$1" x="461.715" y="373.41" rot="R0"/>
<instance part="R6" gate="G$1" x="506.365" y="373.41" rot="R0"/>
<instance part="J4" gate="G$1" x="328.95" y="305.39" rot="R0"/>
<instance part="SW2" gate="G$1" x="379.7" y="305.39" rot="R0"/>
<instance part="R10" gate="G$1" x="425.675" y="305.39" rot="R0"/>
<instance part="R11" gate="G$1" x="468.025" y="305.39" rot="R0"/>
<instance part="R12" gate="G$1" x="510.375" y="305.39" rot="R0"/>
<instance part="R13" gate="G$1" x="552.725" y="305.39" rot="R0"/>
<instance part="R14" gate="G$1" x="325.325" y="278.96" rot="R0"/>
<instance part="D5" gate="G$1" x="369.4" y="278.96" rot="R0"/>
<instance part="R15" gate="G$1" x="415.2" y="278.96" rot="R0"/>
<instance part="D6" gate="G$1" x="465.6" y="278.96" rot="R0"/>
<instance part="R16" gate="G$1" x="514.85" y="278.96" rot="R0"/>
<instance part="D7" gate="G$1" x="561.8" y="278.96" rot="R0"/>
<instance part="U5" gate="G$1" x="333.55" y="234.61" rot="R0"/>
<instance part="D4" gate="G$1" x="390.05" y="234.61" rot="R0"/>
<instance part="R7" gate="G$1" x="439.475" y="234.61" rot="R0"/>
<instance part="JP2" gate="G$1" x="488.9" y="234.61" rot="R0"/>
<instance part="R8" gate="G$1" x="537.175" y="234.61" rot="R0"/>
<instance part="R9" gate="G$1" x="324.75" y="211.18" rot="R0"/>
<instance part="C20" gate="G$1" x="366.125" y="211.18" rot="R0"/>
<instance part="J3" gate="G$1" x="411.7" y="211.18" rot="R0"/>
</instances><nets>
<net name="ADDR0" class="0">
<segment>
<pinref part="U3" gate="G$1" pin="25"/>
<wire x1="58.94" y1="334.04" x2="56.4" y2="334.04" width="0.1524" layer="91"/>
<label x="56.4" y="334.04" size="1.778" layer="95" rot="R0">ADDR0</label>
</segment>
<segment>
<pinref part="SW2" gate="G$1" pin="1"/>
<wire x1="369.54" y1="296.5" x2="372.08" y2="296.5" width="0.1524" layer="91"/>
<label x="372.08" y="296.5" size="1.778" layer="95" rot="R0">ADDR0</label>
</segment>
<segment>
<pinref part="R10" gate="G$1" pin="1"/>
<wire x1="420.595" y1="305.39" x2="423.135" y2="305.39" width="0.1524" layer="91"/>
<label x="423.135" y="305.39" size="1.778" layer="95" rot="R0">ADDR0</label>
</segment>
</net>
<net name="ADDR1" class="0">
<segment>
<pinref part="U3" gate="G$1" pin="26"/>
<wire x1="58.94" y1="336.58" x2="56.4" y2="336.58" width="0.1524" layer="91"/>
<label x="56.4" y="336.58" size="1.778" layer="95" rot="R0">ADDR1</label>
</segment>
<segment>
<pinref part="SW2" gate="G$1" pin="3"/>
<wire x1="369.54" y1="301.58" x2="372.08" y2="301.58" width="0.1524" layer="91"/>
<label x="372.08" y="301.58" size="1.778" layer="95" rot="R0">ADDR1</label>
</segment>
<segment>
<pinref part="R11" gate="G$1" pin="1"/>
<wire x1="462.945" y1="305.39" x2="465.485" y2="305.39" width="0.1524" layer="91"/>
<label x="465.485" y="305.39" size="1.778" layer="95" rot="R0">ADDR1</label>
</segment>
</net>
<net name="ADDR2" class="0">
<segment>
<pinref part="U3" gate="G$1" pin="27"/>
<wire x1="58.94" y1="339.12" x2="56.4" y2="339.12" width="0.1524" layer="91"/>
<label x="56.4" y="339.12" size="1.778" layer="95" rot="R0">ADDR2</label>
</segment>
<segment>
<pinref part="SW2" gate="G$1" pin="5"/>
<wire x1="369.54" y1="306.66" x2="372.08" y2="306.66" width="0.1524" layer="91"/>
<label x="372.08" y="306.66" size="1.778" layer="95" rot="R0">ADDR2</label>
</segment>
<segment>
<pinref part="R12" gate="G$1" pin="1"/>
<wire x1="505.295" y1="305.39" x2="507.835" y2="305.39" width="0.1524" layer="91"/>
<label x="507.835" y="305.39" size="1.778" layer="95" rot="R0">ADDR2</label>
</segment>
</net>
<net name="ADDR3" class="0">
<segment>
<pinref part="U3" gate="G$1" pin="28"/>
<wire x1="58.94" y1="341.66" x2="56.4" y2="341.66" width="0.1524" layer="91"/>
<label x="56.4" y="341.66" size="1.778" layer="95" rot="R0">ADDR3</label>
</segment>
<segment>
<pinref part="SW2" gate="G$1" pin="7"/>
<wire x1="369.54" y1="311.74" x2="372.08" y2="311.74" width="0.1524" layer="91"/>
<label x="372.08" y="311.74" size="1.778" layer="95" rot="R0">ADDR3</label>
</segment>
<segment>
<pinref part="R13" gate="G$1" pin="1"/>
<wire x1="547.645" y1="305.39" x2="550.185" y2="305.39" width="0.1524" layer="91"/>
<label x="550.185" y="305.39" size="1.778" layer="95" rot="R0">ADDR3</label>
</segment>
</net>
<net name="BOOT0" class="0">
<segment>
<pinref part="U3" gate="G$1" pin="44"/>
<wire x1="58.94" y1="382.3" x2="56.4" y2="382.3" width="0.1524" layer="91"/>
<label x="56.4" y="382.3" size="1.778" layer="95" rot="R0">BOOT0</label>
</segment>
<segment>
<pinref part="JP1" gate="G$1" pin="2"/>
<wire x1="69.69" y1="295.15" x2="72.23" y2="295.15" width="0.1524" layer="91"/>
<label x="72.23" y="295.15" size="1.778" layer="95" rot="R0">BOOT0</label>
</segment>
<segment>
<pinref part="R2" gate="G$1" pin="1"/>
<wire x1="120.17" y1="295.15" x2="122.71" y2="295.15" width="0.1524" layer="91"/>
<label x="122.71" y="295.15" size="1.778" layer="95" rot="R0">BOOT0</label>
</segment>
</net>
<net name="BOOT1" class="0">
<segment>
<pinref part="U3" gate="G$1" pin="20"/>
<wire x1="33.54" y1="382.3" x2="36.08" y2="382.3" width="0.1524" layer="91"/>
<label x="36.08" y="382.3" size="1.778" layer="95" rot="R0">BOOT1</label>
</segment>
<segment>
<pinref part="R3" gate="G$1" pin="1"/>
<wire x1="161.37" y1="295.15" x2="163.91" y2="295.15" width="0.1524" layer="91"/>
<label x="163.91" y="295.15" size="1.778" layer="95" rot="R0">BOOT1</label>
</segment>
</net>
<net name="GND" class="0">
<segment>
<pinref part="U3" gate="G$1" pin="8"/>
<wire x1="33.54" y1="351.82" x2="36.08" y2="351.82" width="0.1524" layer="91"/>
<label x="36.08" y="351.82" size="1.778" layer="95" rot="R0">GND</label>
</segment>
<segment>
<pinref part="U3" gate="G$1" pin="23"/>
<wire x1="33.54" y1="389.92" x2="36.08" y2="389.92" width="0.1524" layer="91"/>
<label x="36.08" y="389.92" size="1.778" layer="95" rot="R0">GND</label>
</segment>
<segment>
<pinref part="U3" gate="G$1" pin="35"/>
<wire x1="58.94" y1="359.44" x2="56.4" y2="359.44" width="0.1524" layer="91"/>
<label x="56.4" y="359.44" size="1.778" layer="95" rot="R0">GND</label>
</segment>
<segment>
<pinref part="U3" gate="G$1" pin="47"/>
<wire x1="58.94" y1="389.92" x2="56.4" y2="389.92" width="0.1524" layer="91"/>
<label x="56.4" y="389.92" size="1.778" layer="95" rot="R0">GND</label>
</segment>
<segment>
<pinref part="Y1" gate="G$1" pin="2"/>
<wire x1="109.305" y1="355.63" x2="109.305" y2="353.09" width="0.1524" layer="91"/>
<label x="109.305" y="353.09" size="1.778" layer="95" rot="R90">GND</label>
</segment>
<segment>
<pinref part="Y1" gate="G$1" pin="4"/>
<wire x1="109.305" y1="370.87" x2="109.305" y2="373.41" width="0.1524" layer="91"/>
<label x="109.305" y="373.41" size="1.778" layer="95" rot="R90">GND</label>
</segment>
<segment>
<pinref part="C7" gate="G$1" pin="2"/>
<wire x1="163.985" y1="363.25" x2="161.445" y2="363.25" width="0.1524" layer="91"/>
<label x="161.445" y="363.25" size="1.778" layer="95" rot="R0">GND</label>
</segment>
<segment>
<pinref part="C8" gate="G$1" pin="2"/>
<wire x1="206.11" y1="363.25" x2="203.57" y2="363.25" width="0.1524" layer="91"/>
<label x="203.57" y="363.25" size="1.778" layer="95" rot="R0">GND</label>
</segment>
<segment>
<pinref part="C9" gate="G$1" pin="2"/>
<wire x1="247.085" y1="363.25" x2="244.545" y2="363.25" width="0.1524" layer="91"/>
<label x="244.545" y="363.25" size="1.778" layer="95" rot="R0">GND</label>
</segment>
<segment>
<pinref part="C10" gate="G$1" pin="2"/>
<wire x1="36.705" y1="316.5" x2="34.165" y2="316.5" width="0.1524" layer="91"/>
<label x="34.165" y="316.5" size="1.778" layer="95" rot="R0">GND</label>
</segment>
<segment>
<pinref part="C11" gate="G$1" pin="2"/>
<wire x1="75.955" y1="316.5" x2="73.415" y2="316.5" width="0.1524" layer="91"/>
<label x="73.415" y="316.5" size="1.778" layer="95" rot="R0">GND</label>
</segment>
<segment>
<pinref part="C12" gate="G$1" pin="2"/>
<wire x1="115.205" y1="316.5" x2="112.665" y2="316.5" width="0.1524" layer="91"/>
<label x="112.665" y="316.5" size="1.778" layer="95" rot="R0">GND</label>
</segment>
<segment>
<pinref part="C13" gate="G$1" pin="2"/>
<wire x1="154.455" y1="316.5" x2="151.915" y2="316.5" width="0.1524" layer="91"/>
<label x="151.915" y="316.5" size="1.778" layer="95" rot="R0">GND</label>
</segment>
<segment>
<pinref part="C14" gate="G$1" pin="2"/>
<wire x1="193.705" y1="316.5" x2="191.165" y2="316.5" width="0.1524" layer="91"/>
<label x="191.165" y="316.5" size="1.778" layer="95" rot="R0">GND</label>
</segment>
<segment>
<pinref part="C15" gate="G$1" pin="2"/>
<wire x1="274.155" y1="316.5" x2="271.615" y2="316.5" width="0.1524" layer="91"/>
<label x="271.615" y="316.5" size="1.778" layer="95" rot="R0">GND</label>
</segment>
<segment>
<pinref part="SW1" gate="G$1" pin="2"/>
<wire x1="38.605" y1="295.15" x2="36.065" y2="295.15" width="0.1524" layer="91"/>
<label x="36.065" y="295.15" size="1.778" layer="95" rot="R0">GND</label>
</segment>
<segment>
<pinref part="JP1" gate="G$1" pin="1"/>
<wire x1="69.69" y1="292.61" x2="72.23" y2="292.61" width="0.1524" layer="91"/>
<label x="72.23" y="292.61" size="1.778" layer="95" rot="R0">GND</label>
</segment>
<segment>
<pinref part="R2" gate="G$1" pin="2"/>
<wire x1="130.33" y1="295.15" x2="127.79" y2="295.15" width="0.1524" layer="91"/>
<label x="127.79" y="295.15" size="1.778" layer="95" rot="R0">GND</label>
</segment>
<segment>
<pinref part="R3" gate="G$1" pin="2"/>
<wire x1="171.53" y1="295.15" x2="168.99" y2="295.15" width="0.1524" layer="91"/>
<label x="168.99" y="295.15" size="1.778" layer="95" rot="R0">GND</label>
</segment>
<segment>
<pinref part="J2" gate="G$1" pin="4"/>
<wire x1="201.69" y1="298.96" x2="204.23" y2="298.96" width="0.1524" layer="91"/>
<label x="204.23" y="298.96" size="1.778" layer="95" rot="R0">GND</label>
</segment>
<segment>
<pinref part="C16" gate="G$1" pin="2"/>
<wire x1="36.705" y1="273.8" x2="34.165" y2="273.8" width="0.1524" layer="91"/>
<label x="34.165" y="273.8" size="1.778" layer="95" rot="R0">GND</label>
</segment>
<segment>
<pinref part="C17" gate="G$1" pin="2"/>
<wire x1="75.955" y1="273.8" x2="73.415" y2="273.8" width="0.1524" layer="91"/>
<label x="73.415" y="273.8" size="1.778" layer="95" rot="R0">GND</label>
</segment>
<segment>
<pinref part="D1" gate="G$1" pin="1"/>
<wire x1="113.72" y1="231.99" x2="116.26" y2="231.99" width="0.1524" layer="91"/>
<label x="116.26" y="231.99" size="1.778" layer="95" rot="R0">GND</label>
</segment>
<segment>
<pinref part="C1" gate="G$1" pin="2"/>
<wire x1="208.18" y1="231.99" x2="205.64" y2="231.99" width="0.1524" layer="91"/>
<label x="205.64" y="231.99" size="1.778" layer="95" rot="R0">GND</label>
</segment>
<segment>
<pinref part="U1" gate="G$1" pin="3"/>
<wire x1="250.28" y1="224.37" x2="250.28" y2="221.83" width="0.1524" layer="91"/>
<label x="250.28" y="221.83" size="1.778" layer="95" rot="R90">GND</label>
</segment>
<segment>
<pinref part="U1" gate="G$1" pin="5"/>
<wire x1="241.39" y1="233.26" x2="243.93" y2="233.26" width="0.1524" layer="91"/>
<label x="243.93" y="233.26" size="1.778" layer="95" rot="R0">GND</label>
</segment>
<segment>
<pinref part="U1" gate="G$1" pin="6"/>
<wire x1="252.82" y1="224.37" x2="252.82" y2="221.83" width="0.1524" layer="91"/>
<label x="252.82" y="221.83" size="1.778" layer="95" rot="R90">GND</label>
</segment>
<segment>
<pinref part="D3" gate="G$1" pin="1"/>
<wire x1="28.67" y1="213.18" x2="31.21" y2="213.18" width="0.1524" layer="91"/>
<label x="31.21" y="213.18" size="1.778" layer="95" rot="R0">GND</label>
</segment>
<segment>
<pinref part="C2" gate="G$1" pin="2"/>
<wire x1="121.405" y1="213.18" x2="118.865" y2="213.18" width="0.1524" layer="91"/>
<label x="118.865" y="213.18" size="1.778" layer="95" rot="R0">GND</label>
</segment>
<segment>
<pinref part="C3" gate="G$1" pin="2"/>
<wire x1="158.355" y1="213.18" x2="155.815" y2="213.18" width="0.1524" layer="91"/>
<label x="155.815" y="213.18" size="1.778" layer="95" rot="R0">GND</label>
</segment>
<segment>
<pinref part="C5" gate="G$1" pin="2"/>
<wire x1="195.305" y1="213.18" x2="192.765" y2="213.18" width="0.1524" layer="91"/>
<label x="192.765" y="213.18" size="1.778" layer="95" rot="R0">GND</label>
</segment>
<segment>
<pinref part="U2" gate="G$1" pin="1"/>
<wire x1="36.68" y1="163.75" x2="36.68" y2="161.21" width="0.1524" layer="91"/>
<label x="36.68" y="161.21" size="1.778" layer="95" rot="R90">GND</label>
</segment>
<segment>
<pinref part="C4" gate="G$1" pin="2"/>
<wire x1="88.605" y1="171.37" x2="86.065" y2="171.37" width="0.1524" layer="91"/>
<label x="86.065" y="171.37" size="1.778" layer="95" rot="R0">GND</label>
</segment>
<segment>
<pinref part="C6" gate="G$1" pin="2"/>
<wire x1="127.855" y1="171.37" x2="125.315" y2="171.37" width="0.1524" layer="91"/>
<label x="125.315" y="171.37" size="1.778" layer="95" rot="R0">GND</label>
</segment>
<segment>
<pinref part="U4" gate="G$1" pin="5"/>
<wire x1="320.515" y1="364.52" x2="323.055" y2="364.52" width="0.1524" layer="91"/>
<label x="323.055" y="364.52" size="1.778" layer="95" rot="R0">GND</label>
</segment>
<segment>
<pinref part="U4" gate="G$1" pin="7"/>
<wire x1="320.515" y1="369.6" x2="323.055" y2="369.6" width="0.1524" layer="91"/>
<label x="323.055" y="369.6" size="1.778" layer="95" rot="R0">GND</label>
</segment>
<segment>
<pinref part="U4" gate="G$1" pin="10"/>
<wire x1="320.515" y1="377.22" x2="323.055" y2="377.22" width="0.1524" layer="91"/>
<label x="323.055" y="377.22" size="1.778" layer="95" rot="R0">GND</label>
</segment>
<segment>
<pinref part="U4" gate="G$1" pin="12"/>
<wire x1="320.515" y1="382.3" x2="323.055" y2="382.3" width="0.1524" layer="91"/>
<label x="323.055" y="382.3" size="1.778" layer="95" rot="R0">GND</label>
</segment>
<segment>
<pinref part="C18" gate="G$1" pin="2"/>
<wire x1="385.595" y1="373.41" x2="383.055" y2="373.41" width="0.1524" layer="91"/>
<label x="383.055" y="373.41" size="1.778" layer="95" rot="R0">GND</label>
</segment>
<segment>
<pinref part="C19" gate="G$1" pin="2"/>
<wire x1="424.845" y1="373.41" x2="422.305" y2="373.41" width="0.1524" layer="91"/>
<label x="422.305" y="373.41" size="1.778" layer="95" rot="R0">GND</label>
</segment>
<segment>
<pinref part="J4" gate="G$1" pin="4"/>
<wire x1="318.79" y1="309.2" x2="321.33" y2="309.2" width="0.1524" layer="91"/>
<label x="321.33" y="309.2" size="1.778" layer="95" rot="R0">GND</label>
</segment>
<segment>
<pinref part="SW2" gate="G$1" pin="2"/>
<wire x1="369.54" y1="299.04" x2="372.08" y2="299.04" width="0.1524" layer="91"/>
<label x="372.08" y="299.04" size="1.778" layer="95" rot="R0">GND</label>
</segment>
<segment>
<pinref part="SW2" gate="G$1" pin="4"/>
<wire x1="369.54" y1="304.12" x2="372.08" y2="304.12" width="0.1524" layer="91"/>
<label x="372.08" y="304.12" size="1.778" layer="95" rot="R0">GND</label>
</segment>
<segment>
<pinref part="SW2" gate="G$1" pin="6"/>
<wire x1="369.54" y1="309.2" x2="372.08" y2="309.2" width="0.1524" layer="91"/>
<label x="372.08" y="309.2" size="1.778" layer="95" rot="R0">GND</label>
</segment>
<segment>
<pinref part="SW2" gate="G$1" pin="8"/>
<wire x1="369.54" y1="314.28" x2="372.08" y2="314.28" width="0.1524" layer="91"/>
<label x="372.08" y="314.28" size="1.778" layer="95" rot="R0">GND</label>
</segment>
<segment>
<pinref part="D5" gate="G$1" pin="2"/>
<wire x1="374.48" y1="278.96" x2="371.94" y2="278.96" width="0.1524" layer="91"/>
<label x="371.94" y="278.96" size="1.778" layer="95" rot="R0">GND</label>
</segment>
<segment>
<pinref part="U5" gate="G$1" pin="5"/>
<wire x1="333.55" y1="224.45" x2="333.55" y2="221.91" width="0.1524" layer="91"/>
<label x="333.55" y="221.91" size="1.778" layer="95" rot="R90">GND</label>
</segment>
<segment>
<pinref part="D4" gate="G$1" pin="3"/>
<wire x1="390.05" y1="226.99" x2="390.05" y2="224.45" width="0.1524" layer="91"/>
<label x="390.05" y="224.45" size="1.778" layer="95" rot="R90">GND</label>
</segment>
<segment>
<pinref part="R9" gate="G$1" pin="2"/>
<wire x1="329.83" y1="211.18" x2="327.29" y2="211.18" width="0.1524" layer="91"/>
<label x="327.29" y="211.18" size="1.778" layer="95" rot="R0">GND</label>
</segment>
<segment>
<pinref part="C20" gate="G$1" pin="2"/>
<wire x1="371.205" y1="211.18" x2="368.665" y2="211.18" width="0.1524" layer="91"/>
<label x="368.665" y="211.18" size="1.778" layer="95" rot="R0">GND</label>
</segment>
<segment>
<pinref part="J3" gate="G$1" pin="3"/>
<wire x1="401.54" y1="213.72" x2="404.08" y2="213.72" width="0.1524" layer="91"/>
<label x="404.08" y="213.72" size="1.778" layer="95" rot="R0">GND</label>
</segment>
</net>
<net name="I2C_SCL" class="0">
<segment>
<pinref part="U3" gate="G$1" pin="42"/>
<wire x1="58.94" y1="377.22" x2="56.4" y2="377.22" width="0.1524" layer="91"/>
<label x="56.4" y="377.22" size="1.778" layer="95" rot="R0">I2C_SCL</label>
</segment>
<segment>
<pinref part="U4" gate="G$1" pin="4"/>
<wire x1="320.515" y1="361.98" x2="323.055" y2="361.98" width="0.1524" layer="91"/>
<label x="323.055" y="361.98" size="1.778" layer="95" rot="R0">I2C_SCL</label>
</segment>
<segment>
<pinref part="R5" gate="G$1" pin="2"/>
<wire x1="466.795" y1="373.41" x2="464.255" y2="373.41" width="0.1524" layer="91"/>
<label x="464.255" y="373.41" size="1.778" layer="95" rot="R0">I2C_SCL</label>
</segment>
</net>
<net name="I2C_SDA" class="0">
<segment>
<pinref part="U3" gate="G$1" pin="43"/>
<wire x1="58.94" y1="379.76" x2="56.4" y2="379.76" width="0.1524" layer="91"/>
<label x="56.4" y="379.76" size="1.778" layer="95" rot="R0">I2C_SDA</label>
</segment>
<segment>
<pinref part="U4" gate="G$1" pin="6"/>
<wire x1="320.515" y1="367.06" x2="323.055" y2="367.06" width="0.1524" layer="91"/>
<label x="323.055" y="367.06" size="1.778" layer="95" rot="R0">I2C_SDA</label>
</segment>
<segment>
<pinref part="R6" gate="G$1" pin="2"/>
<wire x1="511.445" y1="373.41" x2="508.905" y2="373.41" width="0.1524" layer="91"/>
<label x="508.905" y="373.41" size="1.778" layer="95" rot="R0">I2C_SDA</label>
</segment>
</net>
<net name="LED_PWR" class="0">
<segment>
<pinref part="R14" gate="G$1" pin="2"/>
<wire x1="330.405" y1="278.96" x2="327.865" y2="278.96" width="0.1524" layer="91"/>
<label x="327.865" y="278.96" size="1.778" layer="95" rot="R0">LED_PWR</label>
</segment>
<segment>
<pinref part="D5" gate="G$1" pin="1"/>
<wire x1="364.32" y1="278.96" x2="366.86" y2="278.96" width="0.1524" layer="91"/>
<label x="366.86" y="278.96" size="1.778" layer="95" rot="R0">LED_PWR</label>
</segment>
</net>
<net name="LED_STAT" class="0">
<segment>
<pinref part="U3" gate="G$1" pin="2"/>
<wire x1="33.54" y1="336.58" x2="36.08" y2="336.58" width="0.1524" layer="91"/>
<label x="36.08" y="336.58" size="1.778" layer="95" rot="R0">LED_STAT</label>
</segment>
<segment>
<pinref part="D6" gate="G$1" pin="2"/>
<wire x1="470.68" y1="278.96" x2="468.14" y2="278.96" width="0.1524" layer="91"/>
<label x="468.14" y="278.96" size="1.778" layer="95" rot="R0">LED_STAT</label>
</segment>
</net>
<net name="LED_STAT_A" class="0">
<segment>
<pinref part="R15" gate="G$1" pin="2"/>
<wire x1="420.28" y1="278.96" x2="417.74" y2="278.96" width="0.1524" layer="91"/>
<label x="417.74" y="278.96" size="1.778" layer="95" rot="R0">LED_STAT_A</label>
</segment>
<segment>
<pinref part="D6" gate="G$1" pin="1"/>
<wire x1="460.52" y1="278.96" x2="463.06" y2="278.96" width="0.1524" layer="91"/>
<label x="463.06" y="278.96" size="1.778" layer="95" rot="R0">LED_STAT_A</label>
</segment>
</net>
<net name="LED_TX" class="0">
<segment>
<pinref part="U3" gate="G$1" pin="14"/>
<wire x1="33.54" y1="367.06" x2="36.08" y2="367.06" width="0.1524" layer="91"/>
<label x="36.08" y="367.06" size="1.778" layer="95" rot="R0">LED_TX</label>
</segment>
<segment>
<pinref part="D7" gate="G$1" pin="2"/>
<wire x1="566.88" y1="278.96" x2="564.34" y2="278.96" width="0.1524" layer="91"/>
<label x="564.34" y="278.96" size="1.778" layer="95" rot="R0">LED_TX</label>
</segment>
</net>
<net name="LED_TX_A" class="0">
<segment>
<pinref part="R16" gate="G$1" pin="2"/>
<wire x1="519.93" y1="278.96" x2="517.39" y2="278.96" width="0.1524" layer="91"/>
<label x="517.39" y="278.96" size="1.778" layer="95" rot="R0">LED_TX_A</label>
</segment>
<segment>
<pinref part="D7" gate="G$1" pin="1"/>
<wire x1="556.72" y1="278.96" x2="559.26" y2="278.96" width="0.1524" layer="91"/>
<label x="559.26" y="278.96" size="1.778" layer="95" rot="R0">LED_TX_A</label>
</segment>
</net>
<net name="NRST" class="0">
<segment>
<pinref part="U3" gate="G$1" pin="7"/>
<wire x1="33.54" y1="349.28" x2="36.08" y2="349.28" width="0.1524" layer="91"/>
<label x="36.08" y="349.28" size="1.778" layer="95" rot="R0">NRST</label>
</segment>
<segment>
<pinref part="R1" gate="G$1" pin="2"/>
<wire x1="233.93" y1="316.5" x2="231.39" y2="316.5" width="0.1524" layer="91"/>
<label x="231.39" y="316.5" size="1.778" layer="95" rot="R0">NRST</label>
</segment>
<segment>
<pinref part="C15" gate="G$1" pin="1"/>
<wire x1="263.995" y1="316.5" x2="266.535" y2="316.5" width="0.1524" layer="91"/>
<label x="266.535" y="316.5" size="1.778" layer="95" rot="R0">NRST</label>
</segment>
<segment>
<pinref part="SW1" gate="G$1" pin="1"/>
<wire x1="28.445" y1="295.15" x2="30.985" y2="295.15" width="0.1524" layer="91"/>
<label x="30.985" y="295.15" size="1.778" layer="95" rot="R0">NRST</label>
</segment>
</net>
<net name="OSC_IN" class="0">
<segment>
<pinref part="U3" gate="G$1" pin="5"/>
<wire x1="33.54" y1="344.2" x2="36.08" y2="344.2" width="0.1524" layer="91"/>
<label x="36.08" y="344.2" size="1.778" layer="95" rot="R0">OSC_IN</label>
</segment>
<segment>
<pinref part="Y1" gate="G$1" pin="1"/>
<wire x1="99.145" y1="363.25" x2="101.685" y2="363.25" width="0.1524" layer="91"/>
<label x="101.685" y="363.25" size="1.778" layer="95" rot="R0">OSC_IN</label>
</segment>
<segment>
<pinref part="C7" gate="G$1" pin="1"/>
<wire x1="153.825" y1="363.25" x2="156.365" y2="363.25" width="0.1524" layer="91"/>
<label x="156.365" y="363.25" size="1.778" layer="95" rot="R0">OSC_IN</label>
</segment>
</net>
<net name="OSC_OUT" class="0">
<segment>
<pinref part="U3" gate="G$1" pin="6"/>
<wire x1="33.54" y1="346.74" x2="36.08" y2="346.74" width="0.1524" layer="91"/>
<label x="36.08" y="346.74" size="1.778" layer="95" rot="R0">OSC_OUT</label>
</segment>
<segment>
<pinref part="Y1" gate="G$1" pin="3"/>
<wire x1="119.465" y1="363.25" x2="116.925" y2="363.25" width="0.1524" layer="91"/>
<label x="116.925" y="363.25" size="1.778" layer="95" rot="R0">OSC_OUT</label>
</segment>
<segment>
<pinref part="C8" gate="G$1" pin="1"/>
<wire x1="195.95" y1="363.25" x2="198.49" y2="363.25" width="0.1524" layer="91"/>
<label x="198.49" y="363.25" size="1.778" layer="95" rot="R0">OSC_OUT</label>
</segment>
</net>
<net name="RS485_A" class="0">
<segment>
<pinref part="U5" gate="G$1" pin="6"/>
<wire x1="343.71" y1="233.34" x2="341.17" y2="233.34" width="0.1524" layer="91"/>
<label x="341.17" y="233.34" size="1.778" layer="95" rot="R0">RS485_A</label>
</segment>
<segment>
<pinref part="D4" gate="G$1" pin="1"/>
<wire x1="379.89" y1="233.34" x2="382.43" y2="233.34" width="0.1524" layer="91"/>
<label x="382.43" y="233.34" size="1.778" layer="95" rot="R0">RS485_A</label>
</segment>
<segment>
<pinref part="JP2" gate="G$1" pin="1"/>
<wire x1="478.74" y1="233.34" x2="481.28" y2="233.34" width="0.1524" layer="91"/>
<label x="481.28" y="233.34" size="1.778" layer="95" rot="R0">RS485_A</label>
</segment>
<segment>
<pinref part="R8" gate="G$1" pin="1"/>
<wire x1="532.095" y1="234.61" x2="534.635" y2="234.61" width="0.1524" layer="91"/>
<label x="534.635" y="234.61" size="1.778" layer="95" rot="R0">RS485_A</label>
</segment>
<segment>
<pinref part="J3" gate="G$1" pin="1"/>
<wire x1="401.54" y1="208.64" x2="404.08" y2="208.64" width="0.1524" layer="91"/>
<label x="404.08" y="208.64" size="1.778" layer="95" rot="R0">RS485_A</label>
</segment>
</net>
<net name="RS485_B" class="0">
<segment>
<pinref part="U5" gate="G$1" pin="7"/>
<wire x1="343.71" y1="235.88" x2="341.17" y2="235.88" width="0.1524" layer="91"/>
<label x="341.17" y="235.88" size="1.778" layer="95" rot="R0">RS485_B</label>
</segment>
<segment>
<pinref part="D4" gate="G$1" pin="2"/>
<wire x1="379.89" y1="235.88" x2="382.43" y2="235.88" width="0.1524" layer="91"/>
<label x="382.43" y="235.88" size="1.778" layer="95" rot="R0">RS485_B</label>
</segment>
<segment>
<pinref part="R7" gate="G$1" pin="2"/>
<wire x1="444.555" y1="234.61" x2="442.015" y2="234.61" width="0.1524" layer="91"/>
<label x="442.015" y="234.61" size="1.778" layer="95" rot="R0">RS485_B</label>
</segment>
<segment>
<pinref part="R9" gate="G$1" pin="1"/>
<wire x1="319.67" y1="211.18" x2="322.21" y2="211.18" width="0.1524" layer="91"/>
<label x="322.21" y="211.18" size="1.778" layer="95" rot="R0">RS485_B</label>
</segment>
<segment>
<pinref part="J3" gate="G$1" pin="2"/>
<wire x1="401.54" y1="211.18" x2="404.08" y2="211.18" width="0.1524" layer="91"/>
<label x="404.08" y="211.18" size="1.778" layer="95" rot="R0">RS485_B</label>
</segment>
</net>
<net name="RS485_DE" class="0">
<segment>
<pinref part="U3" gate="G$1" pin="29"/>
<wire x1="58.94" y1="344.2" x2="56.4" y2="344.2" width="0.1524" layer="91"/>
<label x="56.4" y="344.2" size="1.778" layer="95" rot="R0">RS485_DE</label>
</segment>
<segment>
<pinref part="U5" gate="G$1" pin="2"/>
<wire x1="323.39" y1="233.34" x2="325.93" y2="233.34" width="0.1524" layer="91"/>
<label x="325.93" y="233.34" size="1.778" layer="95" rot="R0">RS485_DE</label>
</segment>
<segment>
<pinref part="U5" gate="G$1" pin="3"/>
<wire x1="323.39" y1="235.88" x2="325.93" y2="235.88" width="0.1524" layer="91"/>
<label x="325.93" y="235.88" size="1.778" layer="95" rot="R0">RS485_DE</label>
</segment>
</net>
<net name="SENSOR_INT" class="0">
<segment>
<pinref part="U3" gate="G$1" pin="41"/>
<wire x1="58.94" y1="374.68" x2="56.4" y2="374.68" width="0.1524" layer="91"/>
<label x="56.4" y="374.68" size="1.778" layer="95" rot="R0">SENSOR_INT</label>
</segment>
<segment>
<pinref part="U4" gate="G$1" pin="11"/>
<wire x1="320.515" y1="379.76" x2="323.055" y2="379.76" width="0.1524" layer="91"/>
<label x="323.055" y="379.76" size="1.778" layer="95" rot="R0">SENSOR_INT</label>
</segment>
</net>
<net name="SWCLK" class="0">
<segment>
<pinref part="U3" gate="G$1" pin="37"/>
<wire x1="58.94" y1="364.52" x2="56.4" y2="364.52" width="0.1524" layer="91"/>
<label x="56.4" y="364.52" size="1.778" layer="95" rot="R0">SWCLK</label>
</segment>
<segment>
<pinref part="J2" gate="G$1" pin="3"/>
<wire x1="201.69" y1="296.42" x2="204.23" y2="296.42" width="0.1524" layer="91"/>
<label x="204.23" y="296.42" size="1.778" layer="95" rot="R0">SWCLK</label>
</segment>
</net>
<net name="SWDIO" class="0">
<segment>
<pinref part="U3" gate="G$1" pin="34"/>
<wire x1="58.94" y1="356.9" x2="56.4" y2="356.9" width="0.1524" layer="91"/>
<label x="56.4" y="356.9" size="1.778" layer="95" rot="R0">SWDIO</label>
</segment>
<segment>
<pinref part="J2" gate="G$1" pin="2"/>
<wire x1="201.69" y1="293.88" x2="204.23" y2="293.88" width="0.1524" layer="91"/>
<label x="204.23" y="293.88" size="1.778" layer="95" rot="R0">SWDIO</label>
</segment>
</net>
<net name="SW_NODE" class="0">
<segment>
<pinref part="U1" gate="G$1" pin="2"/>
<wire x1="261.71" y1="230.72" x2="259.17" y2="230.72" width="0.1524" layer="91"/>
<label x="259.17" y="230.72" size="1.778" layer="95" rot="R0">SW_NODE</label>
</segment>
<segment>
<pinref part="D3" gate="G$1" pin="2"/>
<wire x1="38.83" y1="213.18" x2="36.29" y2="213.18" width="0.1524" layer="91"/>
<label x="36.29" y="213.18" size="1.778" layer="95" rot="R0">SW_NODE</label>
</segment>
<segment>
<pinref part="L1" gate="G$1" pin="1"/>
<wire x1="71.595" y1="213.18" x2="74.135" y2="213.18" width="0.1524" layer="91"/>
<label x="74.135" y="213.18" size="1.778" layer="95" rot="R0">SW_NODE</label>
</segment>
</net>
<net name="TERM_A" class="0">
<segment>
<pinref part="R7" gate="G$1" pin="1"/>
<wire x1="434.395" y1="234.61" x2="436.935" y2="234.61" width="0.1524" layer="91"/>
<label x="436.935" y="234.61" size="1.778" layer="95" rot="R0">TERM_A</label>
</segment>
<segment>
<pinref part="JP2" gate="G$1" pin="2"/>
<wire x1="478.74" y1="235.88" x2="481.28" y2="235.88" width="0.1524" layer="91"/>
<label x="481.28" y="235.88" size="1.778" layer="95" rot="R0">TERM_A</label>
</segment>
</net>
<net name="UART_RX" class="0">
<segment>
<pinref part="U3" gate="G$1" pin="13"/>
<wire x1="33.54" y1="364.52" x2="36.08" y2="364.52" width="0.1524" layer="91"/>
<label x="36.08" y="364.52" size="1.778" layer="95" rot="R0">UART_RX</label>
</segment>
<segment>
<pinref part="J4" gate="G$1" pin="3"/>
<wire x1="318.79" y1="306.66" x2="321.33" y2="306.66" width="0.1524" layer="91"/>
<label x="321.33" y="306.66" size="1.778" layer="95" rot="R0">UART_RX</label>
</segment>
</net>
<net name="UART_TX" class="0">
<segment>
<pinref part="U3" gate="G$1" pin="12"/>
<wire x1="33.54" y1="361.98" x2="36.08" y2="361.98" width="0.1524" layer="91"/>
<label x="36.08" y="361.98" size="1.778" layer="95" rot="R0">UART_TX</label>
</segment>
<segment>
<pinref part="J4" gate="G$1" pin="2"/>
<wire x1="318.79" y1="304.12" x2="321.33" y2="304.12" width="0.1524" layer="91"/>
<label x="321.33" y="304.12" size="1.778" layer="95" rot="R0">UART_TX</label>
</segment>
</net>
<net name="USART1_RX" class="0">
<segment>
<pinref part="U3" gate="G$1" pin="31"/>
<wire x1="58.94" y1="349.28" x2="56.4" y2="349.28" width="0.1524" layer="91"/>
<label x="56.4" y="349.28" size="1.778" layer="95" rot="R0">USART1_RX</label>
</segment>
<segment>
<pinref part="U5" gate="G$1" pin="1"/>
<wire x1="323.39" y1="230.8" x2="325.93" y2="230.8" width="0.1524" layer="91"/>
<label x="325.93" y="230.8" size="1.778" layer="95" rot="R0">USART1_RX</label>
</segment>
</net>
<net name="USART1_TX" class="0">
<segment>
<pinref part="U3" gate="G$1" pin="30"/>
<wire x1="58.94" y1="346.74" x2="56.4" y2="346.74" width="0.1524" layer="91"/>
<label x="56.4" y="346.74" size="1.778" layer="95" rot="R0">USART1_TX</label>
</segment>
<segment>
<pinref part="U5" gate="G$1" pin="4"/>
<wire x1="323.39" y1="238.42" x2="325.93" y2="238.42" width="0.1524" layer="91"/>
<label x="325.93" y="238.42" size="1.778" layer="95" rot="R0">USART1_TX</label>
</segment>
</net>
<net name="V3V3" class="0">
<segment>
<pinref part="U3" gate="G$1" pin="1"/>
<wire x1="33.54" y1="334.04" x2="36.08" y2="334.04" width="0.1524" layer="91"/>
<label x="36.08" y="334.04" size="1.778" layer="95" rot="R0">V3V3</label>
</segment>
<segment>
<pinref part="U3" gate="G$1" pin="24"/>
<wire x1="33.54" y1="392.46" x2="36.08" y2="392.46" width="0.1524" layer="91"/>
<label x="36.08" y="392.46" size="1.778" layer="95" rot="R0">V3V3</label>
</segment>
<segment>
<pinref part="U3" gate="G$1" pin="36"/>
<wire x1="58.94" y1="361.98" x2="56.4" y2="361.98" width="0.1524" layer="91"/>
<label x="56.4" y="361.98" size="1.778" layer="95" rot="R0">V3V3</label>
</segment>
<segment>
<pinref part="U3" gate="G$1" pin="48"/>
<wire x1="58.94" y1="392.46" x2="56.4" y2="392.46" width="0.1524" layer="91"/>
<label x="56.4" y="392.46" size="1.778" layer="95" rot="R0">V3V3</label>
</segment>
<segment>
<pinref part="C9" gate="G$1" pin="1"/>
<wire x1="236.925" y1="363.25" x2="239.465" y2="363.25" width="0.1524" layer="91"/>
<label x="239.465" y="363.25" size="1.778" layer="95" rot="R0">V3V3</label>
</segment>
<segment>
<pinref part="C10" gate="G$1" pin="1"/>
<wire x1="26.545" y1="316.5" x2="29.085" y2="316.5" width="0.1524" layer="91"/>
<label x="29.085" y="316.5" size="1.778" layer="95" rot="R0">V3V3</label>
</segment>
<segment>
<pinref part="C11" gate="G$1" pin="1"/>
<wire x1="65.795" y1="316.5" x2="68.335" y2="316.5" width="0.1524" layer="91"/>
<label x="68.335" y="316.5" size="1.778" layer="95" rot="R0">V3V3</label>
</segment>
<segment>
<pinref part="C12" gate="G$1" pin="1"/>
<wire x1="105.045" y1="316.5" x2="107.585" y2="316.5" width="0.1524" layer="91"/>
<label x="107.585" y="316.5" size="1.778" layer="95" rot="R0">V3V3</label>
</segment>
<segment>
<pinref part="C13" gate="G$1" pin="1"/>
<wire x1="144.295" y1="316.5" x2="146.835" y2="316.5" width="0.1524" layer="91"/>
<label x="146.835" y="316.5" size="1.778" layer="95" rot="R0">V3V3</label>
</segment>
<segment>
<pinref part="C14" gate="G$1" pin="1"/>
<wire x1="183.545" y1="316.5" x2="186.085" y2="316.5" width="0.1524" layer="91"/>
<label x="186.085" y="316.5" size="1.778" layer="95" rot="R0">V3V3</label>
</segment>
<segment>
<pinref part="R1" gate="G$1" pin="1"/>
<wire x1="223.77" y1="316.5" x2="226.31" y2="316.5" width="0.1524" layer="91"/>
<label x="226.31" y="316.5" size="1.778" layer="95" rot="R0">V3V3</label>
</segment>
<segment>
<pinref part="JP1" gate="G$1" pin="3"/>
<wire x1="69.69" y1="297.69" x2="72.23" y2="297.69" width="0.1524" layer="91"/>
<label x="72.23" y="297.69" size="1.778" layer="95" rot="R0">V3V3</label>
</segment>
<segment>
<pinref part="J2" gate="G$1" pin="1"/>
<wire x1="201.69" y1="291.34" x2="204.23" y2="291.34" width="0.1524" layer="91"/>
<label x="204.23" y="291.34" size="1.778" layer="95" rot="R0">V3V3</label>
</segment>
<segment>
<pinref part="R4" gate="G$1" pin="1"/>
<wire x1="252.17" y1="295.15" x2="254.71" y2="295.15" width="0.1524" layer="91"/>
<label x="254.71" y="295.15" size="1.778" layer="95" rot="R0">V3V3</label>
</segment>
<segment>
<pinref part="U2" gate="G$1" pin="2"/>
<wire x1="48.11" y1="171.37" x2="45.57" y2="171.37" width="0.1524" layer="91"/>
<label x="45.57" y="171.37" size="1.778" layer="95" rot="R0">V3V3</label>
</segment>
<segment>
<pinref part="U2" gate="G$1" pin="4"/>
<wire x1="39.22" y1="163.75" x2="39.22" y2="161.21" width="0.1524" layer="91"/>
<label x="39.22" y="161.21" size="1.778" layer="95" rot="R90">V3V3</label>
</segment>
<segment>
<pinref part="C4" gate="G$1" pin="1"/>
<wire x1="78.445" y1="171.37" x2="80.985" y2="171.37" width="0.1524" layer="91"/>
<label x="80.985" y="171.37" size="1.778" layer="95" rot="R0">V3V3</label>
</segment>
<segment>
<pinref part="C6" gate="G$1" pin="1"/>
<wire x1="117.695" y1="171.37" x2="120.235" y2="171.37" width="0.1524" layer="91"/>
<label x="120.235" y="171.37" size="1.778" layer="95" rot="R0">V3V3</label>
</segment>
<segment>
<pinref part="U4" gate="G$1" pin="1"/>
<wire x1="320.515" y1="354.36" x2="323.055" y2="354.36" width="0.1524" layer="91"/>
<label x="323.055" y="354.36" size="1.778" layer="95" rot="R0">V3V3</label>
</segment>
<segment>
<pinref part="U4" gate="G$1" pin="8"/>
<wire x1="320.515" y1="372.14" x2="323.055" y2="372.14" width="0.1524" layer="91"/>
<label x="323.055" y="372.14" size="1.778" layer="95" rot="R0">V3V3</label>
</segment>
<segment>
<pinref part="U4" gate="G$1" pin="14"/>
<wire x1="320.515" y1="387.38" x2="323.055" y2="387.38" width="0.1524" layer="91"/>
<label x="323.055" y="387.38" size="1.778" layer="95" rot="R0">V3V3</label>
</segment>
<segment>
<pinref part="C18" gate="G$1" pin="1"/>
<wire x1="375.435" y1="373.41" x2="377.975" y2="373.41" width="0.1524" layer="91"/>
<label x="377.975" y="373.41" size="1.778" layer="95" rot="R0">V3V3</label>
</segment>
<segment>
<pinref part="C19" gate="G$1" pin="1"/>
<wire x1="414.685" y1="373.41" x2="417.225" y2="373.41" width="0.1524" layer="91"/>
<label x="417.225" y="373.41" size="1.778" layer="95" rot="R0">V3V3</label>
</segment>
<segment>
<pinref part="R5" gate="G$1" pin="1"/>
<wire x1="456.635" y1="373.41" x2="459.175" y2="373.41" width="0.1524" layer="91"/>
<label x="459.175" y="373.41" size="1.778" layer="95" rot="R0">V3V3</label>
</segment>
<segment>
<pinref part="R6" gate="G$1" pin="1"/>
<wire x1="501.285" y1="373.41" x2="503.825" y2="373.41" width="0.1524" layer="91"/>
<label x="503.825" y="373.41" size="1.778" layer="95" rot="R0">V3V3</label>
</segment>
<segment>
<pinref part="J4" gate="G$1" pin="1"/>
<wire x1="318.79" y1="301.58" x2="321.33" y2="301.58" width="0.1524" layer="91"/>
<label x="321.33" y="301.58" size="1.778" layer="95" rot="R0">V3V3</label>
</segment>
<segment>
<pinref part="R10" gate="G$1" pin="2"/>
<wire x1="430.755" y1="305.39" x2="428.215" y2="305.39" width="0.1524" layer="91"/>
<label x="428.215" y="305.39" size="1.778" layer="95" rot="R0">V3V3</label>
</segment>
<segment>
<pinref part="R11" gate="G$1" pin="2"/>
<wire x1="473.105" y1="305.39" x2="470.565" y2="305.39" width="0.1524" layer="91"/>
<label x="470.565" y="305.39" size="1.778" layer="95" rot="R0">V3V3</label>
</segment>
<segment>
<pinref part="R12" gate="G$1" pin="2"/>
<wire x1="515.455" y1="305.39" x2="512.915" y2="305.39" width="0.1524" layer="91"/>
<label x="512.915" y="305.39" size="1.778" layer="95" rot="R0">V3V3</label>
</segment>
<segment>
<pinref part="R13" gate="G$1" pin="2"/>
<wire x1="557.805" y1="305.39" x2="555.265" y2="305.39" width="0.1524" layer="91"/>
<label x="555.265" y="305.39" size="1.778" layer="95" rot="R0">V3V3</label>
</segment>
<segment>
<pinref part="R14" gate="G$1" pin="1"/>
<wire x1="320.245" y1="278.96" x2="322.785" y2="278.96" width="0.1524" layer="91"/>
<label x="322.785" y="278.96" size="1.778" layer="95" rot="R0">V3V3</label>
</segment>
<segment>
<pinref part="R15" gate="G$1" pin="1"/>
<wire x1="410.12" y1="278.96" x2="412.66" y2="278.96" width="0.1524" layer="91"/>
<label x="412.66" y="278.96" size="1.778" layer="95" rot="R0">V3V3</label>
</segment>
<segment>
<pinref part="R16" gate="G$1" pin="1"/>
<wire x1="509.77" y1="278.96" x2="512.31" y2="278.96" width="0.1524" layer="91"/>
<label x="512.31" y="278.96" size="1.778" layer="95" rot="R0">V3V3</label>
</segment>
<segment>
<pinref part="U5" gate="G$1" pin="8"/>
<wire x1="333.55" y1="244.77" x2="333.55" y2="247.31" width="0.1524" layer="91"/>
<label x="333.55" y="247.31" size="1.778" layer="95" rot="R90">V3V3</label>
</segment>
<segment>
<pinref part="R8" gate="G$1" pin="2"/>
<wire x1="542.255" y1="234.61" x2="539.715" y2="234.61" width="0.1524" layer="91"/>
<label x="539.715" y="234.61" size="1.778" layer="95" rot="R0">V3V3</label>
</segment>
<segment>
<pinref part="C20" gate="G$1" pin="1"/>
<wire x1="361.045" y1="211.18" x2="363.585" y2="211.18" width="0.1524" layer="91"/>
<label x="363.585" y="211.18" size="1.778" layer="95" rot="R0">V3V3</label>
</segment>
</net>
<net name="V5" class="0">
<segment>
<pinref part="U1" gate="G$1" pin="4"/>
<wire x1="261.71" y1="233.26" x2="259.17" y2="233.26" width="0.1524" layer="91"/>
<label x="259.17" y="233.26" size="1.778" layer="95" rot="R0">V5</label>
</segment>
<segment>
<pinref part="L1" gate="G$1" pin="2"/>
<wire x1="81.755" y1="213.18" x2="79.215" y2="213.18" width="0.1524" layer="91"/>
<label x="79.215" y="213.18" size="1.778" layer="95" rot="R0">V5</label>
</segment>
<segment>
<pinref part="C2" gate="G$1" pin="1"/>
<wire x1="111.245" y1="213.18" x2="113.785" y2="213.18" width="0.1524" layer="91"/>
<label x="113.785" y="213.18" size="1.778" layer="95" rot="R0">V5</label>
</segment>
<segment>
<pinref part="C3" gate="G$1" pin="1"/>
<wire x1="148.195" y1="213.18" x2="150.735" y2="213.18" width="0.1524" layer="91"/>
<label x="150.735" y="213.18" size="1.778" layer="95" rot="R0">V5</label>
</segment>
<segment>
<pinref part="C5" gate="G$1" pin="1"/>
<wire x1="185.145" y1="213.18" x2="187.685" y2="213.18" width="0.1524" layer="91"/>
<label x="187.685" y="213.18" size="1.778" layer="95" rot="R0">V5</label>
</segment>
<segment>
<pinref part="U2" gate="G$1" pin="3"/>
<wire x1="27.79" y1="171.37" x2="30.33" y2="171.37" width="0.1524" layer="91"/>
<label x="30.33" y="171.37" size="1.778" layer="95" rot="R0">V5</label>
</segment>
</net>
<net name="VDDA" class="0">
<segment>
<pinref part="U3" gate="G$1" pin="9"/>
<wire x1="33.54" y1="354.36" x2="36.08" y2="354.36" width="0.1524" layer="91"/>
<label x="36.08" y="354.36" size="1.778" layer="95" rot="R0">VDDA</label>
</segment>
<segment>
<pinref part="R4" gate="G$1" pin="2"/>
<wire x1="262.33" y1="295.15" x2="259.79" y2="295.15" width="0.1524" layer="91"/>
<label x="259.79" y="295.15" size="1.778" layer="95" rot="R0">VDDA</label>
</segment>
<segment>
<pinref part="C16" gate="G$1" pin="1"/>
<wire x1="26.545" y1="273.8" x2="29.085" y2="273.8" width="0.1524" layer="91"/>
<label x="29.085" y="273.8" size="1.778" layer="95" rot="R0">VDDA</label>
</segment>
<segment>
<pinref part="C17" gate="G$1" pin="1"/>
<wire x1="65.795" y1="273.8" x2="68.335" y2="273.8" width="0.1524" layer="91"/>
<label x="68.335" y="273.8" size="1.778" layer="95" rot="R0">VDDA</label>
</segment>
</net>
<net name="VIN" class="0">
<segment>
<pinref part="F1" gate="G$1" pin="1"/>
<wire x1="72.52" y1="231.99" x2="75.06" y2="231.99" width="0.1524" layer="91"/>
<label x="75.06" y="231.99" size="1.778" layer="95" rot="R0">VIN</label>
</segment>
</net>
<net name="VIN_D" class="0">
<segment>
<pinref part="D2" gate="G$1" pin="2"/>
<wire x1="166.23" y1="231.99" x2="163.69" y2="231.99" width="0.1524" layer="91"/>
<label x="163.69" y="231.99" size="1.778" layer="95" rot="R0">VIN_D</label>
</segment>
<segment>
<pinref part="C1" gate="G$1" pin="1"/>
<wire x1="198.02" y1="231.99" x2="200.56" y2="231.99" width="0.1524" layer="91"/>
<label x="200.56" y="231.99" size="1.778" layer="95" rot="R0">VIN_D</label>
</segment>
<segment>
<pinref part="U1" gate="G$1" pin="1"/>
<wire x1="241.39" y1="230.72" x2="243.93" y2="230.72" width="0.1524" layer="91"/>
<label x="243.93" y="230.72" size="1.778" layer="95" rot="R0">VIN_D</label>
</segment>
</net>
<net name="VIN_F" class="0">
<segment>
<pinref part="F1" gate="G$1" pin="2"/>
<wire x1="82.68" y1="231.99" x2="80.14" y2="231.99" width="0.1524" layer="91"/>
<label x="80.14" y="231.99" size="1.778" layer="95" rot="R0">VIN_F</label>
</segment>
<segment>
<pinref part="D1" gate="G$1" pin="2"/>
<wire x1="123.88" y1="231.99" x2="121.34" y2="231.99" width="0.1524" layer="91"/>
<label x="121.34" y="231.99" size="1.778" layer="95" rot="R0">VIN_F</label>
</segment>
<segment>
<pinref part="D2" gate="G$1" pin="1"/>
<wire x1="156.07" y1="231.99" x2="158.61" y2="231.99" width="0.1524" layer="91"/>
<label x="158.61" y="231.99" size="1.778" layer="95" rot="R0">VIN_F</label>
</segment>
</net>
</nets></sheet></sheets></schematic></drawing></eagle>