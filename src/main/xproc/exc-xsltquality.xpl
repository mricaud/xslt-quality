<?xml version="1.0" encoding="UTF-8"?>
<p:declare-step

	xmlns:p="http://www.w3.org/ns/xproc"
	xmlns:c="http://www.w3.org/ns/xproc-step"
	xmlns:err="http://www.w3.org/ns/xproc-error"

	xmlns:exc="http://exproc.org/ns/contrib"
	xmlns:xsd="http://www.w3.org/2001/XMLSchema"

	xmlns:xsltqual="https://github.com/mricaud/xsl-quality"

	type="xsltqual:exc-xsltquality"
	name="main"

	version="3.0"
>
	<!-- EXProc contrib block: https://exproc.org/contrib/guidelines/ -->
	<p:documentation>
		<exc:author>ricaudm@gmail.com</exc:author>
		<exc:pubdate>2026-12-31</exc:pubdate>
		<exc:license>Apache License Version 2.0</exc:license>
		<exc:summary>Schematron tools for checking the quality of XSLT.</exc:summary>
		<exc:version>1.0</exc:version>
		<exc:description>
			An XProc wrapper step for Matthieu Ricaud-Dussarget's (ricaudm@gmail.com) xslt-quality tools published on GitHub (https://github.com/mricaud/xslt-quality).
			The Schematron and XSL scripts lint XSL scripts for best practices.
		</exc:description>
	</p:documentation>

	<p:input port="source" primary="true" content-types="xml">
		<p:documentation>The XSL file to evaluate.</p:documentation>
	</p:input>
	<p:output port="result" primary="true" content-types="xml" pipe="report@schematron-validation">
		<p:documentation>The resulting SVRL.</p:documentation>
	</p:output>

	<p:option name="xsltquality-home" as="xsd:string" required="false" select="resolve-uri( '../sch/' )">
		<p:documentation>The URI to the Schematron relative to the XProc step. This assumes a path like that from the exploded ZIP as the Maven package command; '../sch/'.</p:documentation>
	</p:option>

	<!--
	TODO: 
	This requires overriding the XSL param xslq:conf.uri.
	The parameters map on the validate-with-schematron will need to be updated.
	-->
	<!--
	<p:option name="xsltquality-conf" as="xsd:string" required="false" select="resolve-uri( '../conf/xslt-quality.conf.xml', $xsltquality-home )">
		<p:documentation>The URI to a custom configuration file. The default simply points back to the default config, assuming a URI like that from the exploded ZIP as the Maven package command; '../conf/xslt-quality.conf.xml'.</p:documentation>
	</p:option>
	-->

	<p:variable name="xsltquality-default-conf" as="xsd:string"  select="resolve-uri( '../conf/xslt-quality.conf.xml', $xsltquality-home )">
		<p:documentation>This assumes a URI like that from the exploded ZIP as the Maven package command; '../conf/xslt-quality.conf.xml'.</p:documentation>
	</p:variable>

	<p:variable name="quality-schema" as="xsd:string" select="resolve-uri( 'xslt-quality.sch', $xsltquality-home )"/>

	<p:message select="schema: {$quality-schema}"/>

	<p:identity name="ignore-filecheck-results"/>

	<p:group name="filechecks">
		<p:try>

			<p:file-info name="check-conf" href="{$xsltquality-default-conf}" fail-on-error="true"/>

			<p:catch code="err:XC0134 err:XC0135">
				<p:error code="err:XD0030">
					<p:with-input>
						<error>File check (for the configuration) is either not supported with this implementation of XProc or environmentally restricted.</error>
					</p:with-input>
				</p:error>
			</p:catch>
			<p:catch code="err:XD0011 err:XD0064">
				<p:error code="err:XD0030">
					<p:with-input>
						<error>Specified configuration path is either invalid or the file does not exist: {$xsltquality-default-conf}</error>
					</p:with-input>
				</p:error>
			</p:catch>

		</p:try>

		<p:try>

			<p:file-info name="check-schema" href="{$quality-schema}" fail-on-error="true"/>

			<p:catch code="err:XC0134 err:XC0135">
				<p:error code="err:XD0030">
					<p:with-input>
						<error>File check (for the schema) is either not supported with this implementation of XProc or environmentally restricted.</error>
					</p:with-input>
				</p:error>
			</p:catch>
			<p:catch code="err:XD0011 err:XD0064">
				<p:error code="err:XD0030">
					<p:with-input>
						<error>Specified schema path is either invalid or the file does not exist: {$quality-schema}</error>
					</p:with-input>
				</p:error>
			</p:catch>

		</p:try>
	</p:group>

	<p:sink/>
	<p:identity>
		<p:with-input pipe="@ignore-filecheck-results"/>
	</p:identity>

	<p:validate-with-schematron name="schematron-validation">
		<p:with-input port="schema">
			<p:document href="{$quality-schema}"/>
		</p:with-input>
		<p:with-option name="assert-valid" select="false()"/>
		<p:with-option
			name="parameters"
			select="
					map
					{
						'compile': map {
							'current-sch.filename': '{$xsltquality-default-conf}',
							'xslt-quality_xslt-is-a-library': '0'
						}
					}
				"
			/>
	</p:validate-with-schematron>
	
	<!-- p:validate-with-schematron report pipe linked back to result port on line 34 -->
</p:declare-step>