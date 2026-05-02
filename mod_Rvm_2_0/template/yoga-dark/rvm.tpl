<!-- BEGIN information -->
<div id="infos">
    <ul>
      <div class="information">{information.INFORMATION}</li>
    </ul>
</div>
<!-- END information -->

<!-- BEGIN title1 -->
<div class="titrePage">{L_RVM_TITLE}</div>
<!-- END title1 -->

<div>
<!-- BEGIN form -->
[ <a href="{U_RVM}" title="{L_BACK_HINT}">{L_BACK}</a> ]
<!-- END form -->

<!-- BEGIN title -->
[ <a href="{U_HOME}" title="{L_RETURN_HINT}">{lang:home}</a> ]
<!-- END title -->
</div>

<!-- BEGIN navigation -->
<div  class="admin">
{navigation.NAV_BAR}
</div>
<!-- END navigation -->

<!-- BEGIN rvm -->
<br>
  <table class="tableRvm" style="width:80%;" >
    <tr class="row1">
      <td class="tablervm">
        <table class="tablervm" style="width:100%";>
	<!-- BEGIN rvm_translation -->
	  <tr class="rvmThrow">
	    <td class="rvmSubject">
	    <!-- BEGIN admin -->
	    <span class="rvmLanguage">{rvm.rvm_translation.admin.LANG_TITLE} -></span>
	    <!-- END admin -->
	    {rvm.rvm_translation.SUBJECT}
	    </td>
	    <td class="rvmInfo">
	    <span class="rvmDate">{rvm.RVM_DATE}</span>
	    </td>
	  </tr>
	  <tr>
	    <td class="rvmContent" colspan="2">
	    <!-- BEGIN no_rvm_translation -->
	    <div class="rvmNoTranslation">({L_NO_RVM_TRANSLATION})</div>
	    <!-- END no_rvm_translation -->
	    {rvm.rvm_translation.CONTENT}
	    </td>
	  </tr>
	  <!-- BEGIN admin_link -->
	  <tr>
	    <td class="RvmtranslationMenu" colspan="2">
	    <a href="{rvm.rvm_translation.admin_link.U_TRANSLATE}" title="{L_TRANSLATE_RVM_HINT}"><img src="./template/yoga-dark/theme/traduire.png" alt="{L_TRANSLATE}" /></a> 
	    <a href="{rvm.rvm_translation.admin_link.U_MODIFY}" title="{L_MODIFY}"><img src="./template/yoga-dark/theme/register.png" alt="{L_MODIFY_TRANSLATION_HINT}" /></a>
	    <a href="{rvm.rvm_translation.admin_link.U_DELETE}" title="{L_DELETE_TRANSLATION_HINT}"><img src="./template/yoga-dark/theme/category_delete.png" alt="{lang:delete}" /></a>
	    </td>
	  </tr>
	  <!-- END admin_link -->
	<!-- END rvm_translation -->
	</table>
      </td>
    </tr>
  </table>
<!-- END rvm -->

<!-- BEGIN title_edit_rvm -->
<div class="titrePage">
  <ul class="categoryActions">
    <a href="{delete.URL}" title="{L_DELETE_TRANSLATION_HINT}"><img src="./template/yoga-dark/theme/category_delete.png" alt="{lang:delete}" /></a>
    <a href="{U_RVM}" title="{L_BACK_HINT}"><img src="./template/yoga-dark/theme/up.png" alt="{L_BACK}"</a>
  </ul>
   <h2>{lang:modify}</h2>
<!-- END title_edit_rvm -->

<!-- BEGIN new_rvm -->
<div class="titrePage">
  <ul class="categoryActions">
    <a href="{U_RVM}" title="{L_BACK_HINT}"><img src="./template/yoga-dark/theme/up.png" alt="{L_BACK}"</a>
  </ul>
   <h2>{lang:post_rvm_more}</h2>
<!-- END new_rvm -->

<!-- BEGIN rvm_translation -->
<div class="titrePage">
  <ul class="categoryActions">
    <a href="{U_RVM}" title="{L_BACK_HINT}"><img src="./template/yoga-dark/theme/up.png" alt="{L_BACK}"</a>
  </ul>
   <h2>{lang:post_translation}</h2>
<!-- END rvm_translation -->

<!-- BEGIN form -->
</div>
<form action="{F_ACTION}" method="POST">
  <fieldset>
    <legend>{lang:Informations}</legend>
      <table>
        <tr>
	  <td><strong>{lang:subject}</strong></td>
	  <td>
	  <input name="subject" type="text" size="50" maxlength="50" value="{form.SUBJECT}"/>
	  </td>
	</tr>
	<tr>
	<td><strong>{lang:rvm_description}</strong></td>
	<td>
	<textarea name="content" rows="10"  style="width:200%;">{form.CONTENT}</textarea>
	</td>
       </tr>
     </table>
  </fieldset>
  <fieldset>
    <legend>{lang:Options}</legend>
      <table>
	<tr>
	  <td><strong>{lang:langue}</strong></td>
	  <td>
	  {form.LANG_SELECT}
	  </td>
	</tr>
      </table>
  </fieldset>
  <p style="text-align:center;">
    <input type="hidden" name="idn"  value="{form.RVM_ID}" />
    <input type="hidden" name="idt"  value="{form.RVM_TRANSLATION_ID}" />
    <input type="submit" name="{form.SUBMIT_NAME}" value="{L_SUBMIT}" class="bouton" />
  </p>
</form>
<!-- END form -->

<!-- BEGIN admin -->
<div class="rvmMenu">[ <a href="{U_POST_RVM}">{lang:post_rvm}</a> ]</div>
<!-- END admin -->
<br/>