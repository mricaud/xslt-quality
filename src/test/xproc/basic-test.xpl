<?xml version="1.0" encoding="UTF-8"?>
<p:declare-step 

	xmlns:p="http://www.w3.org/ns/xproc"
	xmlns:c="http://www.w3.org/ns/xproc-step"
	xmlns:err="http://www.w3.org/ns/xproc-error"

	xmlns:exc="http://exproc.org/ns/contrib"

	xmlns:xsltqual="https://github.com/mricaud/xsl-quality"

	xmlns:test="http://test.org/ns"

	type="test:basic-test"
	name="main"

	version="3.0" 
>

	<p:import href="https://github.com/mricaud/xslt-quality/xproc"/>

	<p:input port="source" primary="true" content-types="xml">
		<p:documentation>A Schematron schema.</p:documentation>
	</p:input>

	<p:output port="result" primary="true" content-types="xml">
		<p:documentation>The SVRL report.</p:documentation>
	</p:output>


	<xsltqual:exc-xsltquality/>


</p:declare-step>