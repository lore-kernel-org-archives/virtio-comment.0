Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798558951;
	b=mEHxivEmeie5PLc+8l7L17CQ9y/3N7Jce1qLZf6seNKD8BgRK5b7v/uKDHg6EyQgXY36
	 EQex5jeLQAlQpOE9BkL0k1aCYJ8lHaSqWWT2dSUbmdB137Ej/MO/BmapC54PnpXdO1c7E
	 Yt8JamuOeW6t4ABhlxZ7xtIwzPkBycopNQHz3jLaPvRZpKt5z0A1C+fC7JfMPu7Lxeln3
	 79KLJaD3kHFngJe040aJVZonLTZqbXH3GbV3lXx8Q6aOSd3XKGZWt6ZU60CyfD9s5gnZ3
	 jlRwKrhSndSDR9c/IUkxTIzabK0PVppcA2lw4hp+Jow4JFVwpRzPmhscIAzJMsM+CNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798558951;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:In-Reply-To:
	 X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding;
	bh=gnG+XVoxs5+zPKWHVa7t4S9JcyN4thNYdJDqHAWYLHM=;
	b=tlFGX5JVM+LQxJ0qWVki1X/POoRYF3Q8d4aKbnBiaf0TuWBtWeLvLksx/h/LfNg4HZYD
	 4uhmFHExGC0wlLbWZIrF3WVntAIU6wmGVDTeeOFBjz19G0ULC69beiPjjJTih25JK0SU0
	 mG5xeBux6v9QTIGQZzQS4Uwf8h4eK6p2nUdfWPsRXXvX62SSpNxem6ASlVbDbnfhhYyj9
	 IXM7rFyh3wMDG3R+MAYSwR43rZtORlzgXBgXpjFWiC3LrS+JRHNRHB1A6Mj9tdFs25iC9
	 GJ62EdTEdMNk4HsmpJD7A6brAb1e7JyOIZweBnPOSXXa13u1DzsdDwBKU7O/ReHEGvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=HPhClxvr;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91052606A31F
	for <virtio-comment@lists.linux.dev>; Tue, 29 Dec 2026 15:42:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91052606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=HPhClxvr
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798558949;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=gnG+XVoxs5+zPKWHVa7t4S9JcyN4thNYdJDqHAWYLHM=;
	b=HPhClxvrI7mNEahdpwqEGAswd9icUgUqC18yyi+DlqcZTvOSfgPYia9AW+nfnWLzV376gx
	eEIr9J3AfWlPR07PTVACFa+NCBQ2y8DmJBrbjMqnQUkXHQVyybwAuY0evJI79RF1nrjJrC
	5gGSlV6odUrS1qYesmU9xStTiMjn988=
Received: from mail-wm1-f71.google.com (mail-wm1-f71.google.com
 [209.85.128.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-331-uV6N-reUNryx1gImMZdeGA-1; Tue, 29 Dec 2026 15:42:26 +0000
X-MC-Unique: uV6N-reUNryx1gImMZdeGA-1
X-Mimecast-MFC-AGG-ID: uV6N-reUNryx1gImMZdeGA_1798558945
Received: by mail-wm1-f71.google.com with SMTP id 5b1f17b1804b1-4a17741243eso33373165e9.0
        for <virtio-comment@lists.linux.dev>; Tue, 29 Dec 2026 07:42:25 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798558945; x=1799163745;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=gnG+XVoxs5+zPKWHVa7t4S9JcyN4thNYdJDqHAWYLHM=;
        b=dEWdWnb7ZpgevT4fNwjSzkBWDk70nALZxKDyhDZjKuDHrhQrtc211+rqNbku3gSVzn
         O14Z+jvbDlKA+Byuc/Sf3gn7XADQl21WQFsNm4SPwn9Nv5N0VqHJZabphMZ7uAlj3D8u
         Ndi13K2oTnBEKO3164i8j6CIBdeTSwbnZByyEvmIHTJLTisLZUFk7Uy9aAc5jEzdicp1
         ppXgpq5fI+f+kQx6MpXcS18i+wxPgd7o7gg+Okucw8+31mpZLfGlC9YY79lOGaMrZz87
         dEjDI0N3/I7UREUrKM9gLabCJlcxyWuCdEfcKAjxHZUhfORHCzPhJnf6+HbgiefRKQea
         d5WQ==
X-Gm-Message-State: AB4q+uGUAvMA8UFOTh7YsZQ92nmKipMc3HNAES/kQhPV/lowLgJ8ZMgN
	4ZWgk81WPOArSgoEfhAtRtO0VeEBaOBtfW2uxsmROByYBwn5VBFehkYLACPfxDku15SEXg+DnNH
	LeSH3/5KscRVvBMAeDSvh1f9zxWETDSM4GiQRY5SA6TJtJd653urmoRCh7PG3xzp3k+NaZEFQZU
	nxbXQ=
X-Gm-Gg: AZFdTZeUkmzB4AlJOrOUQJ4hHTiqXcmP/CwcmTxUdnuzDURApBhtXKmNhDdKt6Bok67
	IAA3FOG1VE/DYLD+HGp/84iMfPaGimIZmy57pt+AoYKXsfuuWNJNAOibWsVf4U5ru00gMjNmc6B
	6EFbB1xGS4pu0YT+I2FTEDue7MgWff93JIfyzbr5Mz9APrI7Rh4z86ZC7ZaqzDTZfjoz6W8W84G
	5T3rTPfYqJW5MPAOzhE6ycO+EOfVQ0NRpJoLU4kwk/YP3v1OoV2WQ7reW0Jed+RBHgghyTTr6CC
	GavMQLNJHpJdVJxK/+a4nqInGFO6HXsYRhhl2IQ9NwWdvnbLboxWqCgF604F29yyH6+LEE1ZEcq
	e5XQNRgYqKyEkDPzeDhIMqkdwNtAFgTom7FzngoUzRD9157F4Kod7yCBW
X-Received: by 2002:a05:600c:3b99:b0:4bc:2433:520c with SMTP id 5b1f17b1804b1-4bdcf8dc7f9mr317165045e9.25.1798558944372;
        Tue, 29 Dec 2026 07:42:24 -0800 (PST)
X-Received: by 2002:a05:600c:3b99:b0:4bc:2433:520c with SMTP id 5b1f17b1804b1-4bdcf8dc7f9mr317164685e9.25.1798558943652;
        Tue, 29 Dec 2026 07:42:23 -0800 (PST)
Received: from redhat.com ([37.168.149.6])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5598671sm790642285e9.9.2026.12.29.07.42.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 07:42:22 -0800 (PST)
Date: Tue, 29 Dec 2026 16:42:17 +0100
From: Matias Ezequiel Vara Larsen <mvaralar@redhat.com>
To: Alex =?iso-8859-1?Q?Benn=E9e?= <alex.bennee@linaro.org>
Cc: virtio-comment@lists.linux.dev
Subject: Re: [PATCH v4 02/12] README.md: convert embedded html to proper
 MarkDown
Message-ID: <azPU2dUCWT3iSI5j@redhat.com>
References: <20261126194632.2429425-1-alex.bennee@linaro.org>
 <20261126194632.2429425-3-alex.bennee@linaro.org>
X-Mailing-List: virtio-comment@lists.linux.dev
List-Id: <virtio-comment.lists.linux.dev>
List-Post: <mailto:virtio-comment@lists.linux.dev>
List-Help: <mailto:virtio-comment+help@lists.linux.dev>
List-Subscribe: <mailto:virtio-comment+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtio-comment+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtio-comment+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <20261126194632.2429425-3-alex.bennee@linaro.org>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: stK3sayEXNgunkkZUPorYl-yuMTm8VE29laYzY0OrSc_1798558945
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit

On Thu, Nov 26, 2026 at 07:46:22PM +0000, Alex Bennée wrote:
> There is no point embedding HTML inside the markdown document. It just
> makes it messy to edit. The text is unchanged.
> 
> While I tried to exactly match the old layout I ended up making some
> pragmatic fixes:
> 
>   - used # instead of ... in the code blocks
>   - added missing - to "To do" sections
>   - didn't attempt to block indent the lines notably "OSX users.." and
>     the text under "Troubleshooting notes:"
> 
> The mailing list emails are also now properly linked for emphasis and
> mailto: click-ability.
> 
> Signed-off-by: Alex Bennée <alex.bennee@linaro.org>
> 
> ---
> v4
>   - fixed a typo'd link
>   - remove link markup from code example
> ---
>  README.md | 387 +++++++++++++++++++++---------------------------------
>  1 file changed, 152 insertions(+), 235 deletions(-)
> 
> diff --git a/README.md b/README.md
> index 13ab05b..ecf09d6 100644
> --- a/README.md
> +++ b/README.md
> @@ -1,252 +1,169 @@
> -<div>
> -<h2>README</h2>
> +## README
>  
> -<p>Members of the <a href="https://www.oasis-open.org/committees/virtio/">OASIS Virtual I/O Device (VIRTIO) TC</a> create and manage technical content in this TC GitHub repository ( <a href="https://github.com/oasis-tcs/virtio-spec">https://github.com/oasis-tcs/virtio-spec</a> ) as part of the TC's chartered work (<i>i.e.</i>, the program of work and deliverables described in its <a href="https://www.oasis-open.org/committees/virtio/charter.php">charter</a>).</p>
> +Members of the [OASIS Virtual I/O Device (VIRTIO) TC](https://www.oasis-open.org/committees/virtio/) create and manage technical content in this TC GitHub repository ( [https://github.com/oasis-tcs/virtio-spec](https://github.com/oasis-tcs/virtio-spec) ) as part of the TC's chartered work (*i.e.*, the program of work and deliverables described in its [charter](https://www.oasis-open.org/committees/virtio/charter.php)).
>  
> -<p>OASIS TC GitHub repositories, as described in <a href="https://www.oasis-open.org/resources/tcadmin/github-repositories-for-oasis-tc-members-chartered-work">GitHub Repositories for OASIS TC Members' Chartered Work</a>, are governed by the OASIS <a href="https://www.oasis-open.org/policies-guidelines/tc-process">TC Process</a>, <a href="https://www.oasis-open.org/policies-guidelines/ipr">IPR Policy</a>, and other policies, similar to TC Wikis, TC JIRA issues tracking instances, TC SVN/Subversion repositories, etc.  While they make use of public GitHub repositories, these TC GitHub repositories are distinct from <a href="https://www.oasis-open.org/resources/open-repositories">OASIS Open Repositories</a>, which are used for development of open source <a href="https://www.oasis-open.org/resources/open-repositories/licenses">licensed</a> content.</p>
> -</div>
> +OASIS TC GitHub repositories, as described in [GitHub Repositories for OASIS TC Members' Chartered Work](https://www.oasis-open.org/resources/tcadmin/github-repositories-for-oasis-tc-members-chartered-work), are governed by the OASIS [TC Process](https://www.oasis-open.org/policies-guidelines/tc-process), [IPR Policy](https://www.oasis-open.org/policies-guidelines/ipr), and other policies, similar to TC Wikis, TC JIRA issues tracking instances, TC SVN/Subversion repositories, etc. While they make use of public GitHub repositories, these TC GitHub repositories are distinct from [OASIS Open Repositories](https://www.oasis-open.org/resources/open-repositories), which are used for development of open source [licensed](https://www.oasis-open.org/resources/open-repositories/licenses) content.
>  
> -<div>
> -<h3>Description</h3>
> +### Description
>  
> -<p>This repository includes the <a href="https://github.com/oasis-tcs/virtio-spec/releases">authoritative source</a> of the VIRTIO (Virtual I/O) Specification document. VIRTIO document describes the specifications of the "virtio" family of devices. These devices are found in virtual environments, yet by design they look like physical devices to the guest within the virtual machine &mdash; and this document treats them as such. This similarity allows the guest to use standard drivers and discovery mechanisms. </p>
> +This repository includes the [authoritative source](https://github.com/oasis-tcs/virtio-spec/releases) of the VIRTIO (Virtual I/O) Specification document. VIRTIO document describes the specifications of the "virtio" family of devices. These devices are found in virtual environments, yet by design they look like physical devices to the guest within the virtual machine — and this document treats them as such. This similarity allows the guest to use standard drivers and discovery mechanisms.
>  
> -<p>The purpose of virtio and this specification is that virtual environments and guests should have a straightforward, efficient, standard and extensible mechanism for virtual devices, rather than boutique per-environment or per-OS mechanisms.</p>
> -</div>
> +The purpose of virtio and this specification is that virtual environments and guests should have a straightforward, efficient, standard and extensible mechanism for virtual devices, rather than boutique per-environment or per-OS mechanisms.
>  
> -<div>
> -<h3>Contributions</h3>
> -<p>As stated in this repository's <a href="https://github.com/oasis-tcs/virtio-spec/blob/master/CONTRIBUTING.md">CONTRIBUTING file</a>, contributors to this repository are expected to be Members of the OASIS virtio TC, for any substantive change requests.  Anyone wishing to contribute to this GitHub project and <a href="https://www.oasis-open.org/join/participation-instructions">participate</a> in the TC's technical activity is invited to join as an OASIS TC Member.  Public feedback is also accepted, subject to the terms of the <a href="https://www.oasis-open.org/policies-guidelines/ipr#appendixa">OASIS Feedback License</a>.</p>
> -</div>
> +### Contributions
>  
> +As stated in this repository's [CONTRIBUTING file](https://github.com/oasis-tcs/virtio-spec/blob/master/CONTRIBUTING.md), contributors to this repository are expected to be Members of the OASIS virtio TC, for any substantive change requests. Anyone wishing to contribute to this GitHub project and [participate](https://www.oasis-open.org/join/participation-instructions) in the TC's technical activity is invited to join as an OASIS TC Member. Public feedback is also accepted, subject to the terms of the [OASIS Feedback License](https://www.oasis-open.org/policies-guidelines/ipr#appendixa).
>  
> +### Licensing
>  
> -<div>
> -<h3>Licensing</h3>
> -<p>Please see the <a href="https://github.com/oasis-tcs/virtio-spec/blob/master/LICENSE.md">LICENSE</a> file for description of the license terms and OASIS policies applicable to the TC's work in this GitHub project. Content in this repository is intended to be part of the virtio TC's permanent record of activity, visible and freely available for all to use, subject to applicable OASIS policies, as presented in the repository <a href="https://github.com/oasis-tcs/virtio-spec/blob/master/LICENSE.md">LICENSE</a> file.</p>
> -</div>
> +Please see the [LICENSE](https://github.com/oasis-tcs/virtio-spec/blob/master/LICENSE.md) file for description of the license terms and OASIS policies applicable to the TC's work in this GitHub project. Content in this repository is intended to be part of the virtio TC's permanent record of activity, visible and freely available for all to use, subject to applicable OASIS policies, as presented in the repository [LICENSE](https://github.com/oasis-tcs/virtio-spec/blob/master/LICENSE.md) file.
>  
> -<div>
> +### Further Description of this Repository
>  
> -<h3>Further Description of this Repository</h3>
> -<h4>Building Instructions</h4>
> -Authoritative version of the specification is maintained in the
> -TeX document format. PDF and HTML versions are made available for
> -ease of use and review.
> -In order to build the HTML and PDF versions of the spec you will need the
> -TeX document production system.
> -The easiest way to get it up and running is probably by installing
> -<a href="https://www.tug.org/texlive/">Tex-Live</a>.
> +#### Building Instructions
>  
> -<dl>Installation cheat sheet:
> -<dt>Fedora:</dt>
> -<dd>
> -<code>
> +Authoritative version of the specification is maintained in the TeX document format. PDF and HTML versions are made available for ease of use and review. In order to build the HTML and PDF versions of the spec you will need the TeX document production system. The easiest way to get it up and running is probably by installing [Tex-Live](https://www.tug.org/texlive/).\
> +Installation cheat sheet:
> +
> +***Fedora:***
> +```bash
>  sudo dnf install texlive-scheme-full
> -</code></dd>
> -<dt>
> -Ubuntu and other Debian derivatives:
> -</dt>
> -<dd>
> -<code>
> +```
> +***Ubuntu and other Debian derivatives:***
> +```bash
>  sudo apt-get install texlive-full
> -</code></dd>
> -<dt>OSX:<dt>
> -<dd>OSX users don't need to install Tex-Live because they already have
> -<a href="http://www.tug.org/mactex/">MacTeX</a> installed.
> -</dd>
> -</dl>
> -<dl>The build process generates a ZIP package file including the
> -original TeX sources, as well as HTML and PDF formatted
> -versions of the specification.
> -<dt>To generate the ZIP package, run:<dt>
> -<dd>
> -<code>
> +```
> +***OSX:***
> +
> +OSX users don't need to install Tex-Live because they already have [MacTeX](http://www.tug.org/mactex/) installed.
> +
> +The build process generates a ZIP package file including the original TeX sources, as well as HTML and PDF formatted versions of the specification.
> +
> +***To generate the ZIP package, run:***
> +```bash
>  ./makeall.sh
> -</code>
> -</dd>
> -<dt>Troubleshooting notes:</dt>
> -<dd> PDFs of the specification can be generated with
> -either MicroSoft's Core fonts for the Web: Arial and Courier New,
> -or Liberation fonts: Liberation Sans and Liberation Mono.
> -Most systems come with one of these two variants included:
> -should you get an error message about missing fonts,
> -you will need to downloads and install one of the above
> -font packages.
> -<dd>
> -</dl>
> -<h4>Providing Feedback</h4>
> -Informal feedback is accepted through the <strong>virtio-comment</strong> mailing list,
> -and is archived in <A HREF="https://lore.kernel.org/virtio-comment/">the mailing list archives</A>.
> -To provide feedback, subscribe by sending mail to
> -<HREF="mailto:virtio-comment+subscribe@lists.linux.dev">virtio-comment+subscribe@lists.linux.dev</A>,
> -then after confirming you agree to the IPR sending your feedback to
> -<HREF="mailto:virtio-comment@lists.linux.dev">virtio-comment@lists.linux.dev</A>.
> -<p>Note that only plain text part of the message is archived, and all
> -attachments are stripped. Accordingly, messages sent to the
> -mailing list should use text/plain encoding and not
> -have any attachments.
> -<p>The preferred form of providing feedback is in form of a patch.
> -A patch can be generated and sent by cloning the spec repository,
> -creating a commit, formatting it as a patch and then sending it.
> -For example:
> -<code>
> -<p>
> -git clone https://github.com/oasis-tcs/virtio-spec.git<br>
> -... edit spec text, and save ...<br>
> -<p>
> -git commit -a<br>
> -... describe the proposed change, in the following format:<br>
> -single line summary<br>
> -<br>
> -detailed description, including motivation for the change<br>
> -<br>
> -Signed-off-by: Name &lt;email&gt;<br>
> -... then save and close the editor ... <br>
> -<p>
> -git format-patch -o proposal1/ HEAD~1..<br>
> -... generates a new directory proposal1/ and a file starting with 0001- ...<br>
> -<p>
> +```
> +***Troubleshooting notes:***
> +  

There is a trailing space here.

> +PDFs of the specification can be generated with either MicroSoft's Core fonts for the Web: Arial and Courier New, or
> +Liberation fonts: Liberation Sans and Liberation Mono. Most systems come with one of these two variants included: should
> +you get an error message about missing fonts, you will need to downloads and install one of the above font packages.
> +
> +#### Providing Feedback
> +
> +Informal feedback is accepted through the **virtio-comment** mailing list, and is archived in [the mailing list archives](https://lore.kernel.org/virtio-comment/). To provide feedback, subscribe by sending mail to [virtio-comment+subscribe@lists.linux.dev](mailto:virtio-comment+subscribe@lists.linux.dev), then after confirming you agree to the IPR sending your feedback to [virtio-comment@lists.linux.dev](mailto:virtio-comment@lists.linux.dev). Note that only plain text part of the message is archived, and all attachments are stripped. Accordingly, messages sent to the mailing list should use `text/plain` encoding and not have any attachments.
> +
> +The preferred form of providing feedback is in form of a **patch**. A patch can be generated and sent by cloning the spec repository, creating a commit, formatting it as a patch and then sending it. For example:
> +
> +```bash
> +git clone https://github.com/oasis-tcs/virtio-spec.git
> +# edit spec text, and save ...
> +git commit -a
> +```
> +
> +Describe the proposed change, in the following format:
> +
> +  > single line summary
> +  > 

There is a trailing space here.

> +  > detailed description, including motivation for the change
> +  >
> +  > Signed-off-by: Name <email>

I think the tag <email> may be removed when parsing it.

> +
> +then save and close the editor
> +
> +```bash
> +git format-patch -o proposal1/ HEAD~1..
> +# generates a new directory proposal1/ and a file starting with 0001- ...
>  git send-email --to=virtio-comment@lists.linux.dev proposal1/0001-*
> -</code>
> -
> -<dl>Optionally, you can use <a
> -href="https://github.com/stefanha/git-publish">git-publish</a> to submit a
> -patch. This project already contains a <em>git-publish</em> profile that will
> -configure some fields, e.g., <em>To</em> field with the right address. After you have
> -installed <em>git-publish</em>, the procedure is the following:
> -
> -<code>
> -<p>
> -git checkout master -b my-feature<br>
> -# work on new commits, add your 'Signed-off-by' lines to each<br>
> -git publish<br>
> -# more work, rebase on master, ...<br>
> -git publish # will send a v2<br>
> -</code>
> -</dl>
> -<dl>
> -<dt>When to use the virtio-comment mailing list:</dt>
> -<dd>
> -  questions and change proposals for the Virtio specification,
> -  including the specification of basic functionality, transports and
> -  devices.
> -</dd>
> -
> -<dt>When <em>not</em> to use the virtio-comment mailing list:</dt>
> -<dd>
> -  questions and change proposals for Virtio drivers and devices
> -  implementing the specification.
> -  (please use the <A HREF="mailto:virtio-dev@lists.linux.dev"> virtio-dev mailing list</A> for this).
> -</dd>
> -
> -<dt>To do:</dt>
> -<dd>
> - send email preferably in text format (best for archiving).
> -</dd>
> -
> -<dt>Not to do:</dt>
> -<dd>
> -<ul>
> -<li> copy both virtio-dev and virtio-comment mailing lists (instead, pick one);
> -<li> send full copies of the virtio spec (in any format).
> -</ul>
> -</dd>
> -
> -</dl>
> -<h4>Note for TC Members</h4>
> -<p>TC Members should review TC specific
> -process rules under "Further Description of this Repository"
> -in <A
> -HREF="https://github.com/oasis-tcs/virtio-admin">https://github.com/oasis-tcs/virtio-admin</A>.
> -
> -</div>
> -<h4>Implementation discussion</h4>
> -Implementation discussion takes place on the <strong>virtio-dev</strong> mailing list,
> -and is archived in <A HREF="https://lore.kernel.org/virtio-dev/">the mailing list archives</A>.
> -To participate in the discussion, subscribe by sending mail to
> -<HREF="mailto:virtio-dev+subscribe@lists.linux.dev">
> -virtio-dev+subscribe@lists.linux.dev</A>.
> -After agreeing to the IPR, to participate in the discussion, send
> -mail to <HREF="mailto:virtio-dev@lists.linux.dev">virtio-dev@lists.linux.dev</A>.
> -<p>This is the correct list to copy on Linux virtio UAPI change proposals.
> -<p>Note that only the plain text part of the message is archived, and all
> -attachments are stripped. Accordingly, messages sent to the
> -mailing list should use text/plain encoding and not
> -have any attachments.
> -
> -<dl>
> -<dt>When to use the virtio-dev mailing list:</dt>
> -<dd>
> -  questions and change proposals for Virtio drivers and devices
> -  implementing the specification.
> -</dd>
> -
> -<dt>When <em>not</em> to use the virtio-dev mailing list:</dt>
> -<dd>
> -  questions and change proposals for the Virtio specification,
> -  including the specification of basic functionality, transports and
> -  devices (please use the <A HREF="mailto:virtio-comment@lists.linux.dev"> virtio-comment mailing list</A> for this).
> -</dd>
> -<dt>To do:</dt>
> -<dd>
> - send email preferably in text format (best for archiving).
> -</dd>
> -
> -<dt>Not to do:</dt>
> -<dd>
> -copy both virtio-dev and virtio-comment mailing lists (instead, pick one).
> -</dd>
> -</dl>
> -
> -<h4>Use of github issues</h4>
> -Note: according to the virtio TC rules, all official TC communication
> -is taking place on one of the TC mailing lists.
> -In particular, all comments must be provided on
> -one of the TC mailing lists. Accordingly, the TC will not respond
> -to comments provided in github issues: github issues are
> -used solely to track integration of comments into the
> -specification.<p>
> +```
> +
> +Optionally, you can use [git-publish](https://github.com/stefanha/git-publish) to submit a patch. This project already contains a *git-publish* profile that will configure some fields, e.g., *To* field with the right address. After you have installed *git-publish*, the procedure is the following:
> +
> +```bash
> +git checkout master -b my-feature
> +# work on new commits, add your 'Signed-off-by' lines to each
> +git publish
> +# more work, rebase on master, ...
> +git publish # will send a v2
> +```
> +
> +***When to use the virtio-comment mailing list:***
> +
> +questions and change proposals for the Virtio specification, including the specification of basic functionality, transports and devices.
> +
> +***When not to use the virtio-comment mailing list:***
> +
> +questions and change proposals for Virtio drivers and devices implementing the specification. (please use the [virtio-dev mailing list](mailto:virtio-dev@lists.linux.dev) for this).
> +
> +***To do:***
> +- send email preferably in text format (best for archiving).
> +
> +***Not to do:***
> +- copy both virtio-dev and virtio-comment mailing lists (instead, pick one);
> +- send full copies of the virtio spec (in any format).
> +
> +#### Note for TC Members
> +
> +TC Members should review TC specific process rules under "Further Description of this Repository" in [https://github.com/oasis-tcs/virtio-admin](https://github.com/oasis-tcs/virtio-admin)

I think this line ended with a '.' before.

> +
> +#### Implementation discussion
> +
> +Implementation discussion takes place on the **virtio-dev** mailing list, and is archived in [the mailing list archives](https://lore.kernel.org/virtio-dev/). To participate in the discussion, subscribe by sending mail to
> +[virtio-dev+subscribe@lists.linux.dev](mailto:virtio-dev+subscribe@lists.linux.dev). After agreeing to the IPR, to participate in the discussion, send mail to [virtio-dev@lists.linux.dev](mailto:virtio-dev@lists.linux.dev). This is the correct list to copy on Linux virtio UAPI change proposals.
> +
> +Note that only the plain text part of the message is archived, and all attachments are stripped. Accordingly, messages sent to the mailing list should use text/plain encoding and not have any attachments.
> +
> +***When to use the virtio-dev mailing list:***
> +
> +questions and change proposals for Virtio drivers and devices implementing the specification.
> +
> +***When not to use the virtio-dev mailing list:***
> +
> +questions and change proposals for the Virtio specification, including the specification of basic functionality, transports and devices (please use the [virtio-comment mailing list](mailto:virtio-comment@lists.linux.dev) for this).
> +
> +***To do:***
> +- send email preferably in text format (best for archiving).
> +
> +***Not to do:***
> +- copy both virtio-dev and virtio-comment mailing lists (instead, pick one).
> +
> +#### Use of github issues
> +
> +Note: according to the virtio TC rules, all official TC communication is taking place on one of the TC mailing lists. In particular, all comments must be provided on one of the TC mailing lists. Accordingly, the TC will not respond to comments provided in github issues: github issues are used solely to track integration of comments into the specification.\
>  To request a TC vote on resolving a specific comment:
> -<ol>
> -<li>Create a github issue, or edit an existing issue, with
> -a short summary of the comment.
> -The issue MUST specify
> -the link to the latest proposal in the TC mailing list
> -archives. <em>Note:</em> the link MUST be in the issue description itself -
> -<em>not</em> in the comments.</li>
> -<li>Reply by email to the comment email, requesting that the TC vote
> -on resolving the issue.
> -The mail requesting the vote should include the following, on a line by itself:<br>
> -<code>
> -Fixes: https://github.com/oasis-tcs/virtio-spec/issues/NNN
> -</code>
> -(NNN is the issue number)<br>
> -For example, you can use the following template when requesting the TC vote:<br>
> -<code>
> -Could please open a voting ballot for these changes?<br>
> -<br>
> -Fixes: https://github.com/oasis-tcs/virtio-spec/issues/NNN<br>
> -</code></li>
> -<li>Please make sure to allow time for review between posting a comment
> -and asking for a vote. </li>
> -</ol>
> -<h4>TC standing rules</h4>
> -The TC adopted the following standing rule:
> -<p>
> -<em>
> -Minor cleanups, including editorial formatting changes, spelling
> -and typo fixes can be committed directly into git for approval as
> -part of the next specification approval ballot.
> -</em>
> -<ol>
> -<li>To request such a commit, reply by email to the comment email, requesting that the
> -issue is resolved under the minor cleanups standing rule.
> -</li>
> -<li>Please make sure to allow time for review between posting a comment
> -and asking for a commit. </li>
> -</ol>
> -
> -<h3>Contact</h3>
> -<p>Please send questions or comments about <a href="https://www.oasis-open.org/resources/tcadmin/github-repositories-for-oasis-tc-members-chartered-work">OASIS TC GitHub repositories</a> to <a href="mailto:robin@oasis-open.org">Robin Cover</a> and <a href="mailto:chet.ensign@oasis-open.org">Chet Ensign</a>.  For questions about content in this repository, please contact the TC Chair or Co-Chairs as listed on the the virtio TC's <a href="https://www.oasis-open.org/committees/virtio/">home page</a>.</p>
> -</div>
> +
> +1. Create a github issue, or edit an existing issue, with a short summary of the comment.
> +   The issue MUST specify the link to the latest proposal in the TC mailing list
> +   archives. *Note:* the link MUST be in the issue description itself - *not* in the comments.
> +
> +2. Reply by email to the comment email, requesting that the TC vote on resolving the issue.
> +   The mail requesting the vote should include the following, on a line by itself:
> +
> +   ```
> +   Fixes: https://github.com/oasis-tcs/virtio-spec/issues/NNN
> +   ```
> +   (NNN is the issue number)
> +
> +   For example, you can use the following template when requesting the TC vote:
> +
> +   ```
> +   Could please open a voting ballot for these changes?
> +
> +   Fixes: https://github.com/oasis-tcs/virtio-spec/issues/NNN
> +   ```
> +
> +3. Please make sure to allow time for review between posting a comment and asking for a vote.
> +
> +#### TC standing rules
> +
> +The TC adopted the following standing rule:\
> +*Minor cleanups, including editorial formatting changes, spelling and typo fixes can be committed directly into git for approval as part of the next specification approval ballot.*
> +
> +1. To request such a commit, reply by email to the comment email, requesting that the issue is resolved under the minor cleanups standing rule.
> +2. Please make sure to allow time for review between posting a comment and asking for a commit.
> +
> +### Contact
> +
> +Please send questions or comments about [OASIS TC GitHub repositories](https://www.oasis-open.org/resources/tcadmin/github-repositories-for-oasis-tc-members-chartered-work)
> +to [Robin Cover](mailto:robin@oasis-open.org) and [Chet Ensign](mailto:chet.ensign@oasis-open.org). For questions about content in this repository, please contact the TC Chair or Co-Chairs
> +as listed on the the virtio TC's [home page](https://www.oasis-open.org/committees/virtio/).
> -- 
> 2.47.3
> 
> 
Reviewed-by: Matias Ezequiel Vara Larsen <mvaralar@redhat.com> 
